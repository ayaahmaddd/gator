import { desc, eq, sql } from "drizzle-orm";
import { db } from "..";
import { feedFollows, feeds, posts } from "../schema";

export async function createPost(input: {
  title?: string | null;
  url: string;
  description?: string | null;
  publishedAt?: Date | null;
  feedId: number;
}) {
  const inserted = await db
    .insert(posts)
    .values({
      title: input.title ?? null,
      url: input.url,
      description: input.description ?? null,
      publishedAt: input.publishedAt ?? null,
      feedId: input.feedId,
    })
    .onConflictDoNothing({ target: posts.url })
    .returning();

  return inserted[0];
}

export async function getPostsForUser(userId: number, limit: number) {
  const rows = await db
    .select({
      postTitle: posts.title,
      postUrl: posts.url,
      postDescription: posts.description,
      postPublishedAt: posts.publishedAt,
      feedName: feeds.name,
      feedUrl: feeds.url,
    })
    .from(posts)
    .innerJoin(feeds, eq(posts.feedId, feeds.id))
    .innerJoin(feedFollows, eq(feedFollows.feedId, feeds.id))
    .where(eq(feedFollows.userId, userId))
    .orderBy(sql`${posts.publishedAt} DESC NULLS LAST`, desc(posts.id))
    .limit(limit);

  return rows;
}
