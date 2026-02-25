import { readConfig, setUser } from "./config.js";
import { createUser, getUserByName, deleteAllUsers, getUsers } from "./lib/db/queries/users.js";
import { createFeed, getFeedByUrl, getFeedsWithUsers } from "./lib/db/queries/feeds.js";
import { fetchFeed } from "./rss.js";
import { getNextFeedToFetch, markFeedFetched } from "./lib/db/queries/feeds.js";
import { createPost, getPostsForUser } from "./lib/db/queries/posts.js";
import { createUser, getUserByName, deleteAllUsers } from "./lib/db/queries/users.js";
import {
  createFeedFollow,
  getFeedFollowsForUser,
  deleteFeedFollowByUserAndFeedId,
} from "./lib/db/queries/feed_follows.js";

import { fetchFeed } from "./rss.js";
import { feeds, users } from "./lib/db/schema.js";

export type Feed = typeof feeds.$inferSelect;
export type User = typeof users.$inferSelect;


export type CommandHandler = (cmdName: string, ...args: string[]) => Promise<void>;
export type CommandsRegistry = Record<string, CommandHandler>;
export type UserCommandHandler = (
  cmdName: string,
  user: User,
  ...args: string[]
) => Promise<void>;
export function middlewareLoggedIn(handler: UserCommandHandler): CommandHandler {
  return async (cmdName: string, ...args: string[]) => {
    const cfg = readConfig();
    const currentUserName = cfg.currentUserName;

    if (!currentUserName) {
      throw new Error("No user logged in");
    }

    const user = await getUserByName(currentUserName);
    if (!user) {
      throw new Error("User not found");
    }

    await handler(cmdName, user, ...args);
  };
}

export function registerCommand(
  registry: CommandsRegistry,
  cmdName: string,
  handler: CommandHandler
): void {
  registry[cmdName] = handler;
}

export async function runCommand(
  registry: CommandsRegistry,
  cmdName: string,
  ...args: string[]
): Promise<void> {
  const handler = registry[cmdName];
  if (!handler) throw new Error(`Unknown command: ${cmdName}`);
  await handler(cmdName, ...args);
}

export async function handlerRegister(cmdName: string, ...args: string[]): Promise<void> {
  if (args.length < 1) throw new Error("register requires a username");

  const name = args[0];

  const existing = await getUserByName(name);
  if (existing) throw new Error("User already exists");

  const created = await createUser(name);

  setUser(name);
  console.log(`User created: ${name}`);
  console.log(created);
}

export async function handlerLogin(cmdName: string, ...args: string[]): Promise<void> {
  if (args.length < 1) throw new Error("login requires a username");

  const name = args[0];

  const existing = await getUserByName(name);
  if (!existing) throw new Error("User does not exist");

  setUser(name);
  console.log(`Logged in as ${name}`);
}
export async function handlerReset(cmdName: string, ...args: string[]): Promise<void> {
  await deleteAllUsers();
  console.log("Database reset successful");
}
export async function handlerUsers(cmdName: string, ...args: string[]): Promise<void> {
  const cfg = readConfig();
  const current = cfg.currentUserName;

  const all = await getUsers();

  for (const u of all) {
    const isCurrent = current !== undefined && u.name === current;
    console.log(`* ${u.name}${isCurrent ? " (current)" : ""}`);
  }
}
export async function handlerAgg(cmdName: string, ...args: string[]): Promise<void> {
  if (args.length < 1) {
    throw new Error("agg requires a time like 1s, 1m, 1h");
  }

  const timeBetweenRequests = parseDuration(args[0]);

  console.log(`Collecting feeds every ${args[0]}`);

  const handleError = (err: unknown) => {
    console.error("Error:", err);
  };

  await scrapeFeeds().catch(handleError);

  const interval = setInterval(() => {
    scrapeFeeds().catch(handleError);
  }, timeBetweenRequests);

  await new Promise<void>((resolve) => {
    process.on("SIGINT", () => {
      console.log("Shutting down feed aggregator...");
      clearInterval(interval);
      resolve();
    });
  });
}


function printFeed(feed: Feed, user: User) {
  console.log(`Feed created:`);
  console.log(`- id: ${feed.id}`);
  console.log(`- name: ${feed.name}`);
  console.log(`- url: ${feed.url}`);
  console.log(`- user: ${user.name}`);
}
export const handlerAddFeed: UserCommandHandler = async (cmdName, user, ...args) => {
  if (args.length < 2) {
    throw new Error("addfeed requires a name and a url");
  }

  const name = args[0];
  const url = args[1];

  const feed = await createFeed(name, url, user.id);
  await createFeedFollow(user.id, feed.id);
  printFeed(feed, user);
};


export const handlerFollow: UserCommandHandler = async (cmdName, user, ...args) => {
  if (args.length < 1) {
    throw new Error("follow requires a url");
  }

  const url = args[0];

  const feed = await getFeedByUrl(url);
  if (!feed) {
    throw new Error("Feed does not exist");
  }

  await createFeedFollow(user.id, feed.id);
  console.log(`Now following: ${feed.name}`);
};
export const handlerUnfollow: UserCommandHandler = async (cmdName, user, ...args) => {
  if (args.length < 1) {
    throw new Error("unfollow requires a url");
  }

  const url = args[0];

  const feed = await getFeedByUrl(url);
  if (!feed) {
    throw new Error("Feed does not exist");
  }

  await deleteFeedFollowByUserAndFeedId(user.id, feed.id);
  console.log(`Unfollowed: ${feed.name}`);
};


export const handlerFollowing: UserCommandHandler = async (cmdName, user, ...args) => {
  const follows = await getFeedFollowsForUser(user.id);

  for (const f of follows) {
    console.log(f.feedName);
  }
};


export async function handlerFeeds(cmdName: string, ...args: string[]): Promise<void> {
  const rows = await getFeedsWithUsers();

  for (const r of rows) {
    console.log(`${r.feedName} - ${r.feedUrl} - ${r.userName}`);
  }
}
function parseDuration(durationStr: string): number {
  const regex = /^(\d+)(ms|s|m|h)$/;
  const match = durationStr.match(regex);
  if (!match) throw new Error("Invalid duration");

  const value = Number(match[1]);
  const unit = match[2];

  switch (unit) {
    case "ms": return value;
    case "s": return value * 1000;
    case "m": return value * 60 * 1000;
    case "h": return value * 60 * 60 * 1000;
    default: throw new Error("Invalid duration");
  }
}
function parsePublishedAt(raw: unknown): Date | null {
  if (typeof raw !== "string") return null;
  const s = raw.trim();
  if (!s) return null;

  const d = new Date(s);
  if (!Number.isNaN(d.getTime())) return d;

  const t = Date.parse(s);
  if (!Number.isNaN(t)) return new Date(t);

  return null;
}

async function scrapeFeeds() {
  const feed = await getNextFeedToFetch();
  if (!feed) {
    console.log("No feeds found");
    return;
  }

  console.log(`Fetching: ${feed.url}`);

  await markFeedFetched(feed.id);

  const rss = await fetchFeed(feed.url);

const itemsRaw =
  (rss as any).items ??
  (rss as any).channel?.items ??
  (rss as any).channel?.item ??
  [];

const items = Array.isArray(itemsRaw) ? itemsRaw : [itemsRaw];

let saved = 0;

for (const item of items) {
  const title = (item as any).title ?? null;

  const url = (item as any).link ?? (item as any).url ?? null;
  if (!url || typeof url !== "string") continue;

  const description = (item as any).description ?? (item as any).content ?? null;

  const publishedRaw =
    (item as any).pubDate ??
    (item as any).published ??
    (item as any).publishedAt ??
    null;

  const publishedAt = parsePublishedAt(publishedRaw);

  const created = await createPost({
    title,
    url,
    description,
    publishedAt,
    feedId: feed.id,
  });

  if (created) saved++;
}

console.log(`Saved ${saved} posts from ${feed.name}`);
}
export const handlerBrowse: UserCommandHandler = async (cmdName, user, ...args) => {
  const limitStr = args[0];
  const limit = limitStr ? Number(limitStr) : 2;

  if (!Number.isFinite(limit) || limit < 1) {
    throw new Error("browse limit must be a positive number");
  }

  const rows = await getPostsForUser(user.id, limit);

  for (const r of rows) {
    console.log(`- ${r.postTitle ?? "(no title)"}`);
    console.log(`  ${r.postUrl}`);
    console.log(`  from: ${r.feedName}`);
    if (r.postPublishedAt) console.log(`  published: ${r.postPublishedAt.toISOString()}`);
    console.log("");
  }
};

