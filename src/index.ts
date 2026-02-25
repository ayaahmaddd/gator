import {
  CommandsRegistry,
  handlerLogin,
 handlerFeeds,
  handlerRegister,
  handlerReset,
  handlerUnfollow,
  handlerUsers,
handlerBrowse,
handlerAgg,
  registerCommand,
  runCommand,
handlerAddFeed,
 middlewareLoggedIn,
handlerFollow,
 handlerFollowing,
} from "./commands.js";

async function main() {
  const registry: CommandsRegistry = {};
  registerCommand(registry, "login", handlerLogin);
registerCommand(registry, "feeds", handlerFeeds);
  registerCommand(registry, "register", handlerRegister);
registerCommand(registry, "browse", middlewareLoggedIn(handlerBrowse));
registerCommand(registry, "unfollow", middlewareLoggedIn(handlerUnfollow));
  registerCommand(registry, "reset", handlerReset);
registerCommand(registry, "users", handlerUsers);
registerCommand(registry, "agg", handlerAgg);
registerCommand(registry, "addfeed", middlewareLoggedIn(handlerAddFeed));
registerCommand(registry, "follow", middlewareLoggedIn(handlerFollow));
registerCommand(registry, "following", middlewareLoggedIn(handlerFollowing));

  const args = process.argv.slice(2);

  if (args.length < 1) {
    console.error("Not enough arguments provided.");
    process.exit(1);
  }

  const [cmdName, ...cmdArgs] = args;

  try {
    await runCommand(registry, cmdName, ...cmdArgs);
  } catch (err) {
    const message = err instanceof Error ? err.message : String(err);
    console.error(message);
    process.exit(1);
  }

  process.exit(0);
}

main();




