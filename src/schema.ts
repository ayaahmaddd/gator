import { pgTable, serial } from "drizzle-orm/pg-core";

export const healthcheck = pgTable("healthcheck", {
  id: serial("id").primaryKey(),
});
