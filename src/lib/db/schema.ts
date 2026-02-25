import {
  pgTable,
  serial,
  text,
  timestamp,
  integer,
  uniqueIndex,
} from "drizzle-orm/pg-core";
import { users, feeds } from "./schema";
import { relations } from "drizzle-orm";
export const users = pgTable(
  "users",
  {
    id: serial("id").primaryKey(),
    createdAt: timestamp("created_at", { withTimezone: true })
      .notNull()
      .defaultNow(),
    updatedAt: timestamp("updated_at", { withTimezone: true })
      .notNull()
      .defaultNow(),
    name: text("name").notNull(),
  },
  (t) => ({
    nameUnique: uniqueIndex("users_name_unique").on(t.name),
  })
);

export const feeds = pgTable(
  "feeds",
  {
    id: serial("id").primaryKey(),
    createdAt: timestamp("created_at", { withTimezone: true })
      .notNull()
      .defaultNow(),
    updatedAt: timestamp("updated_at", { withTimezone: true })
      .notNull()
      .defaultNow(),
  lastFetchedAt: timestamp("last_fetched_at", { withTimezone: true }),
    name: text("name").notNull(),
    url: text("url").notNull(),
    userId: integer("user_id")
      .notNull()
      .references(() => users.id, { onDelete: "cascade" }),
  },
  (t) => ({
    urlUnique: uniqueIndex("feeds_url_unique").on(t.url),
  })
);

export const feedFollows = pgTable(
  "feed_follows",
  {
    id: serial("id").primaryKey(),
    createdAt: timestamp("created_at", { withTimezone: true })
      .notNull()
      .defaultNow(),
    updatedAt: timestamp("updated_at", { withTimezone: true })
      .notNull()
      .defaultNow(),

    userId: integer("user_id")
      .notNull()
      .references(() => users.id, { onDelete: "cascade" }),

    feedId: integer("feed_id")
      .notNull()
      .references(() => feeds.id, { onDelete: "cascade" }),
  },
  (t) => ({
    userFeedUnique: uniqueIndex("feed_follows_user_feed_unique").on(t.userId, t.feedId),
  })
);
export const posts = pgTable(
  "posts",
  {
    id: serial("id").primaryKey(),
    createdAt: timestamp("created_at", { withTimezone: true }).notNull().defaultNow(),
    updatedAt: timestamp("updated_at", { withTimezone: true }).notNull().defaultNow(),

    title: text("title"), // ممكن تكون null
    url: text("url").notNull(), // لازم unique
    description: text("description"),
    publishedAt: timestamp("published_at", { withTimezone: true }),

    feedId: integer("feed_id")
      .notNull()
      .references(() => feeds.id, { onDelete: "cascade" }),
  },
  (t) => ({
    urlUnique: uniqueIndex("posts_url_unique").on(t.url),
  })
);
