import { eq, sql } from "drizzle-orm";
import { db } from "..";
import { feeds, users } from "../schema";

// موجودة عندك غالبًا:
export async function createFeed(name: string, url: string, userId: number) {
  const [result] = await db
    .insert(feeds)
    .values({ name, url, userId })
    .returning();
  return result;
}

// ✅ NEW: get all feeds + the user who created each feed
export async function getFeedsWithUsers() {
  return await db
    .select({
      feedName: feeds.name,
      feedUrl: feeds.url,
      userName: users.name,
    })
    .from(feeds)
    .innerJoin(users, eq(feeds.userId, users.id));
}

export async function getFeedByUrl(url: string) {
  const [result] = await db.select().from(feeds).where(eq(feeds.url, url));
  return result ?? null;
}
export async function markFeedFetched(feedId: number) {
  await db
    .update(feeds)
    .set({
      lastFetchedAt: sql`now()`,
      updatedAt: sql`now()`,
    })
    .where(eq(feeds.id, feedId));
}

export async function getNextFeedToFetch() {
  const rows = await db
    .select()
    .from(feeds)
    .orderBy(sql`${feeds.lastFetchedAt} ASC NULLS FIRST`)
    .limit(1);

  return rows[0];
}
