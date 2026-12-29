# blood-starters

Ready-to-run starter templates for the [Blood](https://github.com/anomalyco/blood) programming language. Copy one, rename it, and start building.

> Community-made by MadScientist (Zatoshi.dev). Not affiliated with, endorsed by, or supported by Anomaly or the Blood project.

## Templates

| Folder | What it is | Run it |
|---|---|---|
| [`cli-app`](cli-app) | Command-line tool (`wc-lite`) that counts lines, words and bytes from a file or standard input. Shows argument handling, stdin, file reading, `--help` and exit codes. | `cd cli-app && blood run -- --help` |
| [`library`](library) | Library package with `mean`, `min` and `max`, plus tests. Ready to publish from Git with a tag. | `cd library && blood test` |
| [`wasm-game`](wasm-game) | Browser game ("Dot Collector") built on [blood-game-kit](https://github.com/port1991/blood-game-kit), compiled to WebAssembly, with keyboard and touch controls and sound. | `cd wasm-game && ./build.sh` |
| [`http-api`](http-api) | JSON HTTP API (a small notes service) using Blood's first-party `http` package, with a test that runs without a socket. | `cd http-api && blood pkg lock && blood run` |

![wasm-game starter running in the browser](docs/wasm-game.png)

## Copy a template

```sh
git clone https://github.com/port1991/blood-starters
cp -r blood-starters/cli-app my-tool
cd my-tool
```

Then change `name:` in `package.blood` and the `namespace` line in the `.blood` files to your project's name. Blood package names may contain letters, digits, `_`, `-` and `.`; the namespace used in code should use `_` instead of `-`.

Each template is a standalone Blood package, so it also works if you download just that folder.

## Requirements

- Blood 0.0.25 or 0.0.26 ([install instructions](https://github.com/anomalyco/blood#readme)). Blood is pre-alpha; later versions may need small changes.
- Clang 16+ for native builds (`cli-app`, `http-api`).
- Node.js only for the optional headless check `wasm-game/sim.mjs`.
- A browser and a local web server for `wasm-game`.

## Template notes

### cli-app

```sh
cd cli-app
blood run -- README.md        # count a file
printf 'a b\nc\n' | blood run  # count standard input
blood build cli_app.main -o wc-lite
```

### library

Publish your own copy by pushing it to GitHub and tagging it:

```sh
git tag v0.1.0
git push --tags
```

Others then add it with `blood pkg add github:OWNER/REPO@v0.1.0`. Blood has no central package registry.

### wasm-game

```sh
cd wasm-game
./build.sh
cd web && python3 -m http.server 8000
```

Open http://127.0.0.1:8000/index.html. The dependency is pinned to blood-game-kit v0.1.0:

```sh
blood pkg add github:port1991/blood-game-kit@v0.1.0 --name blood_game_kit
```

### http-api

```sh
cd http-api
blood pkg lock     # writes package.lock for your Blood version
blood run
```

Then, in another terminal:

```sh
curl localhost:8080/notes
curl -X POST localhost:8080/notes -H 'content-type: application/json' -d '{"text":"milk"}'
curl localhost:8080/notes/1
```

`package.lock` is not committed because Blood pins first-party packages to the compiler's own release tag, so the lock differs between Blood versions. Run `blood pkg lock` once after copying.

## Limitations

- Blood is pre-alpha. These templates were checked with Blood 0.0.25 and 0.0.26.
- The HTTP template uses Blood's early `http` package. Its TLS and crypto are unaudited, so treat it as a starting point, not a production server.
- The game template runs in the browser only.

## CI

A GitHub Actions workflow that installs Blood 0.0.25 and 0.0.26 from the official releases (checksum verified) and builds and tests all four templates is included at [`ci/github-actions-ci.yml`](ci/github-actions-ci.yml). It is not active yet: copy it to `.github/workflows/ci.yml` to turn it on.

## License

MIT. Copyright (c) 2026 MadScientist (Zatoshi.dev).
