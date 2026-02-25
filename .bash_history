npm install -g typescript
tsc -v
sudo apt update
sudo apt install -y nodejs npm
node -v
npm -v
sudo npm install -g typescript
tsc -v
bootdev run f26d88bd-43d9-4efe-95ac-a610a33f421f
bootdev run f26d88bd-43d9-4efe-95ac-a610a33f421f -s
mkdir -p ts-project
cd ts-project
npm init -y
cat > tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "target": "esnext",
    "lib": ["esnext"]
  }
}
EOF

cat > index.ts <<'EOF'
function main(): void {
  const projectName = "support.ai";
  welcome(projectName);
}

function welcome(name) {
  return "Hello, " + name.toLowerCase();
}

main();
EOF

tsc
bootdev run 7a2ea20c-a3d0-4dd4-95dd-2f42cf157e54
bootdev run 7a2ea20c-a3d0-4dd4-95dd-2f42cf157e54 -s
cat > tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "target": "esnext",
    "lib": ["esnext", "dom", "dom.iterable"],
    "strict": true,
    "verbatimModuleSyntax": true,
    "esModuleInterop": true,
    "moduleDetection": "force",
    "noUncheckedIndexedAccess": true
  }
}
EOF

tsc
cat > index.ts <<'EOF'
function main(): void {
  const projectName = "support.ai";
  console.log(welcome(projectName));
}

function welcome(name: string): string {
  return "Hello, " + name.toLowerCase();
}

main();
EOF

tsc
bootdev run 86482b64-6b30-490f-8356-0ff64f6c2100
bootdev run 86482b64-6b30-490f-8356-0ff64f6c2100 -s
cat > index.html <<'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Support.ai Dev Tool</title>
    <script type="module" src="./legacy.js"></script>
    <script type="module" src="./index.js"></script>
  </head>
  <body>
    <h1>Support.ai Dev Tool</h1>
    <button id="enable-button">Enable Auto-Reply</button>
  </body>
</html>
EOF

cat > legacy.js <<'EOF'
window.supportAI = {
  version: "0.1-alpha",
  enableAutoReply() {
    alert("Auto-reply enabled.");
  },
};
EOF

cat > index.ts <<'EOF'
const button = document.getElementById("enable-button")!;

button.addEventListener("click", () => {
  window.supportAI.enableAutoReply();
});
EOF

cat > global.d.ts <<'EOF'
declare global {
  interface Window {
    supportAI: {
      version: string;
      enableAutoReply: () => void;
    };
  }
}

export {};
EOF

tsc
bootdev run 1bd94663-872e-421f-8683-cf664d125959
bootdev run 1bd94663-872e-421f-8683-cf664d125959 -s
cat > chats.js <<'EOF'
export function log(chats) {
  for (const chat of chats) {
    console.log(`LOG: ${chat.time} | ${chat.message}`);
  }
}

export const chats = [
  {
    time: "2023-01-01T12:00:00Z",
    message: "Mom, I need the doritos",
  },
  {
    time: "2023-01-01T12:02:00Z",
    message: "MOOOOOOOOM I really need the doritos",
  },
];
EOF

cat > index.ts <<'EOF'
import { log, chats } from "./chats.js";

const button = document.getElementById("enable-button")!;

button.addEventListener("click", () => {
  window.supportAI.enableAutoReply();
});

log(chats);
EOF

cat > chats.d.ts <<'EOF'
export declare module "./chats.js" {
  export type Chat = {
    time: string;
    message: string;
  };

  export function log(chats: Chat[]): void;

  export const chats: Chat[];
}
EOF

tsc
cat > chats.d.ts <<'EOF'
declare module "./chats.js" {
  export type Chat = {
    time: string;
    message: string;
  };

  export function log(chats: Chat[]): void;

  export const chats: Chat[];
}
EOF

tsc
cat > chats.d.ts <<'EOF'
export type Chat = {
  time: string;
  message: string;
};

export function log(chats: Chat[]): void;

export const chats: Chat[];
EOF

tsc
bootdev run a545bc1e-8dd4-4eb4-b682-c5cdf4a1c4a1
bootdev run a545bc1e-8dd4-4eb4-b682-c5cdf4a1c4a1 -s
npm i -D typescript
cat package.json
npx tsc
bootdev run e880b327-02c1-42c5-aead-4a9376d23400
bootdev run e880b327-02c1-42c5-aead-4a9376d23400 -s
cat > index.ts <<'EOF'
import { log, chats } from "./chats.js";

const button = document.getElementById("enable-button")!;

button.addEventListener("click", () => {
  // @ts-ignore
  window.supportAI.enableAutoReply();
});

log(chats);
EOF

tsc
bootdev run e880b327-02c1-42c5-aead-4a9376d23400
bootdev run e880b327-02c1-42c5-aead-4a9376d23400 -s
// @ts-ignore
console.log("TypeScript server restart lesson");
tsc
bootdev run 3013c45c-8c29-4ba9-b13f-3848dc0b684e
bootdev run 3013c45c-8c29-4ba9-b13f-3848dc0b684e -s
npm i -D vite
sudo apt update
sudo apt install -y curl
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
nvm install --lts
nvm use --lts
which node
which npm
node -v
npm -v
rm -rf node_modules package-lock.json
npm cache verify
npm i -D vite
git add -A
git commit -m "chore: save old code"
find . -mindepth 1 -maxdepth 1 ! -name ".git" -exec rm -rf {} +
npm create vite@latest . -- --template vanilla-ts
bootdev run 7ab4e888-56a1-4be6-b1e9-30c6b0bbced8
bootdev run 7ab4e888-56a1-4be6-b1e9-30c6b0bbced8 -s
sed -i 's/setCounter(counter + 1)/setCounter(counter + 10)/' src/counter.ts
grep -n "setCounter(counter" src/counter.ts
bootdev run 7ab4e888-56a1-4be6-b1e9-30c6b0bbced8
bootdev run 7ab4e888-56a1-4be6-b1e9-30c6b0bbced8 -s
node --version
nvm install 22.15.0
nvm use 22.15.0
node --version
.nvmrc
cd ~/ts-project
echo "22.15.0" > .nvmrc
ls -a
nvm use
bootdev run 002241a8-2fa9-44c9-a4d9-03bf6ef3a9bb
bootdev run 002241a8-2fa9-44c9-a4d9-03bf6ef3a9bb -s
bootdev upgrade
bootdev version
bootdev run 002241a8-2fa9-44c9-a4d9-03bf6ef3a9bb
bootdev run 002241a8-2fa9-44c9-a4d9-03bf6ef3a9bb -s
cd ~/ts-project
ls
ls src
nano src/main.ts
npm run dev
nano package.json
npm run dev
npx tsc
find dist -maxdepth 3 -type f
npx tsc --pretty false
cat > tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "baseUrl": ".",
    "target": "esnext",
    "module": "esnext",
    "rootDir": "./src",
    "outDir": "./dist",
    "strict": true,
    "moduleResolution": "Node",
    "esModuleInterop": true,
    "skipLibCheck": true
  },
  "include": ["./src/**/*.ts"],
  "exclude": ["node_modules"]
}
EOF

cat > src/main.ts <<'EOF'
function main() {
  console.log("Hello, world!");
}

main();
EOF

rm -rf dist
npx tsc
ls -la dist
npm run dev
bootdev run 647053ef-6952-4841-b783-b491a0bdf496
bootdev run 647053ef-6952-4841-b783-b491a0bdf496 -s
npm install -D vitest
npm pkg set scripts.test="vitest --run"
cat package.json | grep -n '"test"'
cat > src/repl.ts <<'EOF'
export function cleanInput(input: string): string[] {
  // TODO: implement
  return [];
}
EOF

cat > src/repl.test.ts <<'EOF'
import { cleanInput } from "./repl";
import { describe, expect, test } from "vitest";

describe.each([
  {
    input: "  hello  world  ",
    expected: ["hello", "world"],
  },
  {
    input: "Charmander Bulbasaur PIKACHU",
    expected: ["charmander", "bulbasaur", "pikachu"],
  },
  {
    input: "   ONE",
    expected: ["one"],
  },
  {
    input: "",
    expected: [],
  },
  {
    input: "   ",
    expected: [],
  },
])("cleanInput($input)", ({ input, expected }) => {
  test(`Expected: ${JSON.stringify(expected)}`, () => {
    const actual = cleanInput(input);

    expect(actual).toHaveLength(expected.length);
    for (const i in expected) {
      expect(actual[i]).toBe(expected[i]);
    }
  });
});
EOF

npm run test
cat > src/repl.ts <<'EOF'
export function cleanInput(input: string): string[] {
  const cleaned = input.toLowerCase().trim();
  if (cleaned === "") return [];
  return cleaned.split(/\s+/);
}
EOF

npm run test
bootdev run 580c38e6-3a25-4ac7-bf32-d0fe82e4d074
bootdev run 580c38e6-3a25-4ac7-bf32-d0fe82e4d074 -s
cat > src/main.ts <<'EOF'
import { startREPL } from "./repl.js";

function main() {
  startREPL();
}

main();
EOF

cat > src/repl.ts <<'EOF'
import readline from "node:readline";

export function cleanInput(input: string): string[] {
  const cleaned = input.toLowerCase().trim();
  if (cleaned === "") return [];
  return cleaned.split(/\s+/);
}

export function startREPL(): void {
  const rl = readline.createInterface({
    input: process.stdin,
    output: process.stdout,
    prompt: "Pokedex > ",
  });

  rl.prompt();

  rl.on("line", (line: string) => {
    const words = cleanInput(line);

    if (words.length === 0) {
      rl.prompt();
      return;
    }

    console.log(`Your command was: ${words[0]}`);
    rl.prompt();
  });
}
EOF

npm run dev
npm install -D @types/node
nano tsconfig.json
nano src/repl.ts
npm install -D @types/node
rm -rf dist
npm run dev
echo "repl.log" >> .gitignore
npm run dev | tee repl.log
cat repl.log
bootdev run 71da8e5c-13bd-42f4-99b7-30dd1abd208d
bootdev run 71da8e5c-13bd-42f4-99b7-30dd1abd208d -s
cat > src/command.ts <<'EOF'
export type CLICommand = {
  name: string;
  description: string;
  callback: (commands: Record<string, CLICommand>) => void;
};
EOF

cat > src/command_exit.ts <<'EOF'
export function commandExit(): void {
  console.log("Closing the Pokedex... Goodbye!");
  process.exit(0);
}
EOF

cat > src/command_help.ts <<'EOF'
import type { CLICommand } from "./command.js";

export function commandHelp(commands: Record<string, CLICommand>): void {
  console.log("Welcome to the Pokedex!");
  console.log("Usage:\n");

  for (const command of Object.values(commands)) {
    console.log(`${command.name}: ${command.description}`);
  }
}
EOF

cat > src/commands.ts <<'EOF'
import type { CLICommand } from "./command.js";
import { commandExit } from "./command_exit.js";
import { commandHelp } from "./command_help.js";

export function getCommands(): Record<string, CLICommand> {
  return {
    help: {
      name: "help",
      description: "Displays a help message",
      callback: commandHelp,
    },
    exit: {
      name: "exit",
      description: "Exit the Pokedex",
      callback: commandExit,
    },
  };
}
EOF

nano src/repl.ts
rm -rf dist
npm run dev
bootdev run cb8f0181-3152-40ed-801f-6c4a28e48bc6
bootdev run cb8f0181-3152-40ed-801f-6c4a28e48bc6 -s
cat > src/state.ts <<'EOF'
import { createInterface, type Interface } from "readline";

export type CLICommand = {
  name: string;
  description: string;
  callback: (state: State, ...args: string[]) => void;
};

export type State = {
  rl: Interface;
  commands: Record<string, CLICommand>;
};

export function initState(): State {
  const rl = createInterface({
    input: process.stdin,
    output: process.stdout,
    prompt: "Pokedex > ",
  });

  // استيراد متأخر لتجنب circular import
  const { getCommands } = require("./commands.js") as typeof import("./commands.js");
  const commands = getCommands();

  return { rl, commands };
}
EOF

cat > src/commands.ts <<'EOF'
import type { CLICommand } from "./state.js";
import { commandExit } from "./command_exit.js";
import { commandHelp } from "./command_help.js";

export function getCommands(): Record<string, CLICommand> {
  return {
    help: {
      name: "help",
      description: "Displays a help message",
      callback: commandHelp,
    },
    exit: {
      name: "exit",
      description: "Exit the Pokedex",
      callback: commandExit,
    },
  };
}
EOF

cat > src/command_exit.ts <<'EOF'
import type { State } from "./state.js";

export function commandExit(state: State): void {
  console.log("Closing the Pokedex... Goodbye!");
  state.rl.close();
  process.exit(0);
}
EOF

cat > src/command_help.ts <<'EOF'
import type { State } from "./state.js";

export function commandHelp(state: State): void {
  console.log("Welcome to the Pokedex!");
  console.log("Usage:\n");

  for (const cmd of Object.values(state.commands)) {
    console.log(`${cmd.name}: ${cmd.description}`);
  }
}
EOF

cat > src/repl.ts <<'EOF'
import type { State } from "./state.js";

export function cleanInput(input: string): string[] {
  const cleaned = input.toLowerCase().trim();
  if (cleaned === "") return [];
  return cleaned.split(/\s+/);
}

export function startREPL(state: State): void {
  state.rl.prompt();

  state.rl.on("line", (line: string) => {
    const words = cleanInput(line);

    if (words.length === 0) {
      state.rl.prompt();
      return;
    }

    const commandName = words[0];
    const command = state.commands[commandName];

    if (!command) {
      console.log("Unknown command");
      state.rl.prompt();
      return;
    }

    try {
      command.callback(state, ...words.slice(1));
    } catch (err) {
      console.log(err);
    }

    state.rl.prompt();
  });
}
EOF

cat > src/main.ts <<'EOF'
import { startREPL } from "./repl.js";
import { initState } from "./state.js";

function main() {
  const state = initState();
  startREPL(state);
}

main();
EOF

printf "help\nexit\n" | npm run dev
cat > src/state.ts <<'EOF'
import { createInterface, type Interface } from "readline";
import { getCommands } from "./commands.js";

export type CLICommand = {
  name: string;
  description: string;
  callback: (state: State, ...args: string[]) => void;
};

export type State = {
  rl: Interface;
  commands: Record<string, CLICommand>;
};

export function initState(): State {
  const rl = createInterface({
    input: process.stdin,
    output: process.stdout,
    prompt: "Pokedex > ",
  });

  const commands = getCommands();
  return { rl, commands };
}
EOF

rm -rf dist
printf "help\nexit\n" | npm run dev
bootdev run c632b7a8-1c0e-4b3d-a515-a383a3477e0d
bootdev run c632b7a8-1c0e-4b3d-a515-a383a3477e0d -s
cat > src/pokeapi.ts <<'EOF'
export type NamedAPIResource = {
  name: string;
  url: string;
};

export type ShallowLocations = {
  count: number;
  next: string | null;
  previous: string | null;
  results: NamedAPIResource[];
};

export type Location = {
  id: number;
  name: string;
  names: { name: string; language: NamedAPIResource }[];
  areas: NamedAPIResource[];
};

export class PokeAPI {
  private static readonly baseURL = "https://pokeapi.co/api/v2";

  async fetchLocations(pageURL?: string): Promise<ShallowLocations> {
    const url = pageURL ?? `${PokeAPI.baseURL}/location-area`;
    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocations failed: ${res.status} ${res.statusText}`);
    }
    return (await res.json()) as ShallowLocations;
  }

  async fetchLocation(locationName: string): Promise<Location> {
    const url = `${PokeAPI.baseURL}/location/${locationName}`;
    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocation failed: ${res.status} ${res.statusText}`);
    }
    return (await res.json()) as Location;
  }
}
EOF

cat > src/state.ts <<'EOF'
import { createInterface, type Interface } from "readline";
import { getCommands } from "./commands.js";
import { PokeAPI } from "./pokeapi.js";

export type CLICommand = {
  name: string;
  description: string;
  callback: (state: State) => Promise<void>;
};

export type State = {
  rl: Interface;
  commands: Record<string, CLICommand>;
  api: PokeAPI;
  nextLocationsURL: string | null;
  prevLocationsURL: string | null;
};

export function initState(): State {
  const rl = createInterface({
    input: process.stdin,
    output: process.stdout,
    prompt: "Pokedex > ",
  });

  const state: State = {
    rl,
    commands: {} as Record<string, CLICommand>,
    api: new PokeAPI(),
    nextLocationsURL: null,
    prevLocationsURL: null,
  };

  state.commands = getCommands();
  return state;
}
EOF

cat > src/command_map.ts <<'EOF'
import type { State } from "./state.js";

export async function commandMap(state: State): Promise<void> {
  const locations = await state.api.fetchLocations(state.nextLocationsURL ?? undefined);

  state.nextLocationsURL = locations.next;
  state.prevLocationsURL = locations.previous;

  for (const loc of locations.results) {
    console.log(loc.name);
  }
}
EOF

cat > src/command_mapb.ts <<'EOF'
import type { State } from "./state.js";

export async function commandMapb(state: State): Promise<void> {
  if (!state.prevLocationsURL) {
    console.log("you're on the first page");
    return;
  }

  const locations = await state.api.fetchLocations(state.prevLocationsURL);

  state.nextLocationsURL = locations.next;
  state.prevLocationsURL = locations.previous;

  for (const loc of locations.results) {
    console.log(loc.name);
  }
}
EOF

cat > src/command_exit.ts <<'EOF'
import type { State } from "./state.js";

export async function commandExit(state: State): Promise<void> {
  console.log("Closing the Pokedex... Goodbye!");
  state.rl.close();
  process.exit(0);
}
EOF

cat > src/command_help.ts <<'EOF'
import type { State } from "./state.js";

export async function commandHelp(state: State): Promise<void> {
  console.log("Welcome to the Pokedex!");
  console.log("Usage:\n");

  for (const cmd of Object.values(state.commands)) {
    console.log(`${cmd.name}: ${cmd.description}`);
  }
}
EOF

cat > src/commands.ts <<'EOF'
import type { CLICommand } from "./state.js";
import { commandExit } from "./command_exit.js";
import { commandHelp } from "./command_help.js";
import { commandMap } from "./command_map.js";
import { commandMapb } from "./command_mapb.js";

export function getCommands(): Record<string, CLICommand> {
  return {
    help: {
      name: "help",
      description: "Displays a help message",
      callback: commandHelp,
    },
    map: {
      name: "map",
      description: "Displays the next 20 locations",
      callback: commandMap,
    },
    mapb: {
      name: "mapb",
      description: "Displays the previous 20 locations",
      callback: commandMapb,
    },
    exit: {
      name: "exit",
      description: "Exit the Pokedex",
      callback: commandExit,
    },
  };
}
EOF

cat > src/repl.ts <<'EOF'
import type { State } from "./state.js";

export function cleanInput(input: string): string[] {
  const cleaned = input.toLowerCase().trim();
  if (cleaned === "") return [];
  return cleaned.split(/\s+/);
}

export function startREPL(state: State): void {
  state.rl.prompt();

  state.rl.on("line", async (line: string) => {
    const words = cleanInput(line);

    if (words.length === 0) {
      state.rl.prompt();
      return;
    }

    const commandName = words[0];
    const command = state.commands[commandName];

    if (!command) {
      console.log("Unknown command");
      state.rl.prompt();
      return;
    }

    try {
      await command.callback(state);
    } catch (err) {
      console.log(err);
    }

    state.rl.prompt();
  });
}
EOF

cat > src/main.ts <<'EOF'
import { startREPL } from "./repl.js";
import { initState } from "./state.js";

function main() {
  const state = initState();
  startREPL(state);
}

main();
EOF

echo "repl.log" >> .gitignore
npm run dev | tee repl.log
bootdev run c5d01e17-fa2a-4a3b-8ae8-23a3d9a454d6
bootdev run c5d01e17-fa2a-4a3b-8ae8-23a3d9a454d6 -s
cat > src/pokecache.ts <<'EOF'
export type CacheEntry<T> = {
  createdAt: number;
  val: T;
};

export class Cache {
  #cache = new Map<string, CacheEntry<any>>();
  #reapIntervalId: NodeJS.Timeout | undefined = undefined;
  #interval: number;

  constructor(interval: number) {
    this.#interval = interval;
    this.#startReapLoop();
  }

  add<T>(key: string, val: T): void {
    this.#cache.set(key, { createdAt: Date.now(), val });
  }

  get<T>(key: string): T | undefined {
    const entry = this.#cache.get(key);
    if (!entry) return undefined;
    return entry.val as T;
  }

  #reap(): void {
    const cutoff = Date.now() - this.#interval;
    for (const [key, entry] of this.#cache.entries()) {
      if (entry.createdAt < cutoff) {
        this.#cache.delete(key);
      }
    }
  }

  #startReapLoop(): void {
    if (this.#reapIntervalId) return;
    this.#reapIntervalId = setInterval(() => this.#reap(), this.#interval);
  }

  stopReapLoop(): void {
    if (!this.#reapIntervalId) return;
    clearInterval(this.#reapIntervalId);
    this.#reapIntervalId = undefined;
  }
}
EOF

cat > src/pokeapi.ts <<'EOF'
import { Cache } from "./pokecache.js";

export type NamedAPIResource = {
  name: string;
  url: string;
};

export type ShallowLocations = {
  count: number;
  next: string | null;
  previous: string | null;
  results: NamedAPIResource[];
};

export type Location = {
  id: number;
  name: string;
  names: { name: string; language: NamedAPIResource }[];
  areas: NamedAPIResource[];
};

export class PokeAPI {
  private static readonly baseURL = "https://pokeapi.co/api/v2";
  private cache: Cache;

  constructor(cacheIntervalMs: number = 60_000) {
    this.cache = new Cache(cacheIntervalMs);
  }

  async fetchLocations(pageURL?: string): Promise<ShallowLocations> {
    const url = pageURL ?? `${PokeAPI.baseURL}/location-area`;

    const cached = this.cache.get<ShallowLocations>(url);
    if (cached) {
      // لو تحبي تشوفي الكاش شغال
      // console.log("[cache hit] locations");
      return cached;
    }

    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocations failed: ${res.status} ${res.statusText}`);
    }

    const data = (await res.json()) as ShallowLocations;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocation(locationName: string): Promise<Location> {
    const url = `${PokeAPI.baseURL}/location/${locationName}`;

    const cached = this.cache.get<Location>(url);
    if (cached) {
      // console.log("[cache hit] location");
      return cached;
    }

    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocation failed: ${res.status} ${res.statusText}`);
    }

    const data = (await res.json()) as Location;
    this.cache.add(url, data);
    return data;
  }
}
EOF

cat > src/pokecache.test.ts <<'EOF'
import { describe, expect, test } from "vitest";
import { Cache } from "./pokecache.js";

describe("Cache", () => {
  test("add/get works", () => {
    const cache = new Cache(1000);
    cache.add("a", 123);
    expect(cache.get<number>("a")).toBe(123);
    cache.stopReapLoop();
  });

  test("reaps old entries", async () => {
    const cache = new Cache(20);
    cache.add("x", "hello");

    // انتظري أكثر من interval عشان ينحذف
    await new Promise((r) => setTimeout(r, 40));

    // أعطيه فرصة قصيرة للـ setInterval يشتغل
    await new Promise((r) => setTimeout(r, 10));

    expect(cache.get<string>("x")).toBeUndefined();
    cache.stopReapLoop();
  });
});
EOF

npm run test
bootdev run 062a8eef-3e51-4000-8f80-d8df57075718
bootdev run 062a8eef-3e51-4000-8f80-d8df57075718 -s
sed -i 's/callback: (state: State) => Promise<void>;/callback: (state: State, ...args: string[]) => Promise<void>;/g' src/state.ts
cat > src/repl.ts <<'EOF'
import type { State } from "./state.js";

export function cleanInput(input: string): string[] {
  const cleaned = input.toLowerCase().trim();
  if (cleaned === "") return [];
  return cleaned.split(/\s+/);
}

export function startREPL(state: State): void {
  state.rl.prompt();

  state.rl.on("line", async (line: string) => {
    const words = cleanInput(line);

    if (words.length === 0) {
      state.rl.prompt();
      return;
    }

    const commandName = words[0];
    const args = words.slice(1);
    const command = state.commands[commandName];

    if (!command) {
      console.log("Unknown command");
      state.rl.prompt();
      return;
    }

    try {
      await command.callback(state, ...args);
    } catch (err) {
      console.log(err);
    }

    state.rl.prompt();
  });
}
EOF

cat > src/pokeapi.ts <<'EOF'
import { Cache } from "./pokecache.js";

export type NamedAPIResource = {
  name: string;
  url: string;
};

export type ShallowLocations = {
  count: number;
  next: string | null;
  previous: string | null;
  results: NamedAPIResource[];
};

export type Location = {
  id: number;
  name: string;
  names: { name: string; language: NamedAPIResource }[];
  areas: NamedAPIResource[];
};

export type LocationArea = {
  id: number;
  name: string;
  pokemon_encounters: {
    pokemon: NamedAPIResource;
  }[];
};

export class PokeAPI {
  private static readonly baseURL = "https://pokeapi.co/api/v2";
  private cache: Cache;

  constructor(cacheIntervalMs: number = 60_000) {
    this.cache = new Cache(cacheIntervalMs);
  }

  async fetchLocations(pageURL?: string): Promise<ShallowLocations> {
    const url = pageURL ?? `${PokeAPI.baseURL}/location-area`;

    const cached = this.cache.get<ShallowLocations>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocations failed: ${res.status} ${res.statusText}`);
    }

    const data = (await res.json()) as ShallowLocations;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocation(locationName: string): Promise<Location> {
    const url = `${PokeAPI.baseURL}/location/${locationName}`;

    const cached = this.cache.get<Location>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocation failed: ${res.status} ${res.statusText}`);
    }

    const data = (await res.json()) as Location;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocationArea(areaName: string): Promise<LocationArea> {
    const url = `${PokeAPI.baseURL}/location-area/${areaName}`;

    const cached = this.cache.get<LocationArea>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) {
      throw new Error(`PokeAPI fetchLocationArea failed: ${res.status} ${res.statusText}`);
    }

    const data = (await res.json()) as LocationArea;
    this.cache.add(url, data);
    return data;
  }
}
EOF

cat > src/command_explore.ts <<'EOF'
import type { State } from "./state.js";

export async function commandExplore(state: State, ...args: string[]): Promise<void> {
  const areaName = args[0];
  if (!areaName) {
    console.log("Usage: explore <area_name>");
    return;
  }

  console.log(`Exploring ${areaName}...`);
  const area = await state.api.fetchLocationArea(areaName);

  console.log("Found Pokemon:");
  for (const encounter of area.pokemon_encounters) {
    console.log(` - ${encounter.pokemon.name}`);
  }
}
EOF

cat > src/commands.ts <<'EOF'
import type { CLICommand } from "./state.js";
import { commandExit } from "./command_exit.js";
import { commandHelp } from "./command_help.js";
import { commandMap } from "./command_map.js";
import { commandMapb } from "./command_mapb.js";
import { commandExplore } from "./command_explore.js";

export function getCommands(): Record<string, CLICommand> {
  return {
    help: {
      name: "help",
      description: "Displays a help message",
      callback: commandHelp,
    },
    map: {
      name: "map",
      description: "Displays the next 20 locations",
      callback: commandMap,
    },
    mapb: {
      name: "mapb",
      description: "Displays the previous 20 locations",
      callback: commandMapb,
    },
    explore: {
      name: "explore",
      description: "Explore a location area",
      callback: commandExplore,
    },
    exit: {
      name: "exit",
      description: "Exit the Pokedex",
      callback: commandExit,
    },
  };
}
EOF

echo "repl.log" >> .gitignore
npm run dev | tee repl.log
bootdev run 9a8f1dcb-64c1-499c-9d8e-a375d4102e80
bootdev run 9a8f1dcb-64c1-499c-9d8e-a375d4102e80 -s
cat > src/pokeapi.ts <<'EOF'
import { Cache } from "./pokecache.js";

export type NamedAPIResource = {
  name: string;
  url: string;
};

export type ShallowLocations = {
  count: number;
  next: string | null;
  previous: string | null;
  results: NamedAPIResource[];
};

export type Location = {
  id: number;
  name: string;
  names: { name: string; language: NamedAPIResource }[];
  areas: NamedAPIResource[];
};

export type LocationArea = {
  id: number;
  name: string;
  pokemon_encounters: {
    pokemon: NamedAPIResource;
  }[];
};

export type Pokemon = {
  id: number;
  name: string;
  base_experience: number | null;
};

export class PokeAPI {
  private static readonly baseURL = "https://pokeapi.co/api/v2";
  private cache: Cache;

  constructor(cacheIntervalMs: number = 60_000) {
    this.cache = new Cache(cacheIntervalMs);
  }

  async fetchLocations(pageURL?: string): Promise<ShallowLocations> {
    const url = pageURL ?? `${PokeAPI.baseURL}/location-area`;

    const cached = this.cache.get<ShallowLocations>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocations failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as ShallowLocations;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocation(locationName: string): Promise<Location> {
    const url = `${PokeAPI.baseURL}/location/${locationName}`;

    const cached = this.cache.get<Location>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocation failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as Location;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocationArea(areaName: string): Promise<LocationArea> {
    const url = `${PokeAPI.baseURL}/location-area/${areaName}`;

    const cached = this.cache.get<LocationArea>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocationArea failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as LocationArea;
    this.cache.add(url, data);
    return data;
  }

  async fetchPokemon(pokemonName: string): Promise<Pokemon> {
    const url = `${PokeAPI.baseURL}/pokemon/${pokemonName}`;

    const cached = this.cache.get<Pokemon>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchPokemon failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as Pokemon;
    this.cache.add(url, data);
    return data;
  }
}
EOF

cat > src/pokeapi.ts <<'EOF'
import { Cache } from "./pokecache.js";

export type NamedAPIResource = {
  name: string;
  url: string;
};

export type ShallowLocations = {
  count: number;
  next: string | null;
  previous: string | null;
  results: NamedAPIResource[];
};

export type Location = {
  id: number;
  name: string;
  names: { name: string; language: NamedAPIResource }[];
  areas: NamedAPIResource[];
};

export type LocationArea = {
  id: number;
  name: string;
  pokemon_encounters: {
    pokemon: NamedAPIResource;
  }[];
};

export type Pokemon = {
  id: number;
  name: string;
  base_experience: number | null;
};

export class PokeAPI {
  private static readonly baseURL = "https://pokeapi.co/api/v2";
  private cache: Cache;

  constructor(cacheIntervalMs: number = 60_000) {
    this.cache = new Cache(cacheIntervalMs);
  }

  async fetchLocations(pageURL?: string): Promise<ShallowLocations> {
    const url = pageURL ?? `${PokeAPI.baseURL}/location-area`;

    const cached = this.cache.get<ShallowLocations>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocations failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as ShallowLocations;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocation(locationName: string): Promise<Location> {
    const url = `${PokeAPI.baseURL}/location/${locationName}`;

    const cached = this.cache.get<Location>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocation failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as Location;
    this.cache.add(url, data);
    return data;
  }

  async fetchLocationArea(areaName: string): Promise<LocationArea> {
    const url = `${PokeAPI.baseURL}/location-area/${areaName}`;

    const cached = this.cache.get<LocationArea>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchLocationArea failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as LocationArea;
    this.cache.add(url, data);
    return data;
  }

  async fetchPokemon(pokemonName: string): Promise<Pokemon> {
    const url = `${PokeAPI.baseURL}/pokemon/${pokemonName}`;

    const cached = this.cache.get<Pokemon>(url);
    if (cached) return cached;

    const res = await fetch(url);
    if (!res.ok) throw new Error(`PokeAPI fetchPokemon failed: ${res.status} ${res.statusText}`);

    const data = (await res.json()) as Pokemon;
    this.cache.add(url, data);
    return data;
  }
}
EOF

cat > src/command_catch.ts <<'EOF'
import type { State } from "./state.js";

export async function commandCatch(state: State, ...args: string[]): Promise<void> {
  const name = args[0];
  if (!name) {
    console.log("Usage: catch <pokemon_name>");
    return;
  }

  console.log(`Throwing a Pokeball at ${name}...`);

  const pokemon = await state.api.fetchPokemon(name.toLowerCase());
  const baseExp = pokemon.base_experience ?? 100;

  // فرصة الاصطياد: baseExp أعلى => أصعب
  // clamp بين 0.05 و 0.75 عشان يكون منطقي
  let catchChance = 1 - baseExp / 400;
  if (catchChance < 0.05) catchChance = 0.05;
  if (catchChance > 0.75) catchChance = 0.75;

  const roll = Math.random();
  if (roll < catchChance) {
    state.pokedex[pokemon.name] = pokemon;
    console.log(`${pokemon.name} was caught!`);
  } else {
    console.log(`${pokemon.name} escaped!`);
  }
}
EOF

cat > src/commands.ts <<'EOF'
import type { CLICommand } from "./state.js";
import { commandExit } from "./command_exit.js";
import { commandHelp } from "./command_help.js";
import { commandMap } from "./command_map.js";
import { commandMapb } from "./command_mapb.js";
import { commandExplore } from "./command_explore.js";
import { commandCatch } from "./command_catch.js";

export function getCommands(): Record<string, CLICommand> {
  return {
    help: {
      name: "help",
      description: "Displays a help message",
      callback: commandHelp,
    },
    map: {
      name: "map",
      description: "Displays the next 20 locations",
      callback: commandMap,
    },
    mapb: {
      name: "mapb",
      description: "Displays the previous 20 locations",
      callback: commandMapb,
    },
    explore: {
      name: "explore",
      description: "Explore a location area",
      callback: commandExplore,
    },
    catch: {
      name: "catch",
      description: "Catch a Pokemon",
      callback: commandCatch,
    },
    exit: {
      name: "exit",
      description: "Exit the Pokedex",
      callback: commandExit,
    },
  };
}
EOF

echo "repl.log" >> .gitignore
npm run dev | tee repl.log
grep -n "pokedex" -n src/state.ts
cat > src/state.ts <<'EOF'
import { createInterface, type Interface } from "readline";
import { getCommands } from "./commands.js";
import { PokeAPI, type Pokemon } from "./pokeapi.js";

export type CLICommand = {
  name: string;
  description: string;
  callback: (state: State, ...args: string[]) => Promise<void>;
};

export type State = {
  rl: Interface;
  commands: Record<string, CLICommand>;
  api: PokeAPI;
  nextLocationsURL: string | null;
  prevLocationsURL: string | null;
  pokedex: Record<string, Pokemon>;
};

export function initState(): State {
  const rl = createInterface({
    input: process.stdin,
    output: process.stdout,
    prompt: "Pokedex > ",
  });

  const state: State = {
    rl,
    commands: {} as Record<string, CLICommand>,
    api: new PokeAPI(),
    nextLocationsURL: null,
    prevLocationsURL: null,
    pokedex: {},
  };

  state.commands = getCommands();
  return state;
}
EOF

grep -n "pokedex" src/state.ts
rm -rf dist
npm run dev | tee repl.log
bootdev run e26c1c8d-c4e5-48b6-a580-d7d2dbec4be9
bootdev run e26c1c8d-c4e5-48b6-a580-d7d2dbec4be9 -s
nano src/pokeapi.ts
cat > src/command_inspect.ts <<'EOF'
import type { State } from "./state.js";

export async function commandInspect(state: State, ...args: string[]): Promise<void> {
  const name = args[0];

  if (!name) {
    console.log("Usage: inspect <pokemon>");
    return;
  }

  const pokemon = state.pokedex[name.toLowerCase()];

  if (!pokemon) {
    console.log("you have not caught that pokemon");
    return;
  }

  console.log(`Name: ${pokemon.name}`);
  console.log(`Height: ${pokemon.height}`);
  console.log(`Weight: ${pokemon.weight}`);

  console.log("Stats:");
  for (const s of pokemon.stats) {
    console.log(`  -${s.stat.name}: ${s.base_stat}`);
  }

  console.log("Types:");
  for (const t of pokemon.types) {
    console.log(`  - ${t.type.name}`);
  }
}
EOF

nano src/commands.ts
rm -rf dist
npm run dev
cat > src/command_pokedex.ts <<'EOF'
import type { State } from "./state.js";

export async function commandPokedex(state: State): Promise<void> {
  const names = Object.keys(state.pokedex);

  if (names.length === 0) {
    console.log("You have not caught any Pokemon yet.");
    return;
  }

  console.log("Your Pokedex:");
  for (const name of names) {
    console.log(` - ${name}`);
  }
}
EOF

nano src/commands.ts
rm -rf dist
npm run dev
ls
git status
cd ~/ts-project
git init
git add .
git commit -m "Boot.dev Pokedex CLI"
git branch -M main
git remote add origin https://github.com/ayaahmaddd/pokedexcli.git
git push -u origin main
