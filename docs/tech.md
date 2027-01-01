# Vein: Tech

## Stack

| Part | Choice | Why |
|---|---|---|
| Language | Blood 0.0.28 | The point of the project; already installed in `~/.blood` |
| Terminal UI | `tui` | First-party, no C libraries, has multi-line input and a test harness |
| Reading git | `git` | First-party; reads commits, trees, status and refs |
| Writing git | installed `git` program | No commit-writing function found in Blood's package |
| Comparing versions | `diff` | First-party line diffs and patches |
| Fuzzy matching | `fuzzy` | First-party, made for pickers |
| Markdown preview | `md` | `md.parse_events` gives the structure, which we draw in theme colours. `md.to_ansi` has fixed colours and loses what is code |
| PDF export | installed `typst` program | Handles all scripts and page layout. Blood's `pdf` package cannot lay out text. Note text only ever goes into Typst as string literals, so it cannot act as code |
| Noticing outside changes | `watch` | First-party, uses Linux's own notifications. A scan on a timer would read every note each time |
| Wiki links | our own code | None of the `md` functions we looked at mention wiki links |

### Considered and not used

- **Desktop `ui` first:** on Linux it needs Vulkan, `wgpu-native` v29 in `/usr/local`, and
  Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig packages. Awkward on NixOS.
- **Writing git objects ourselves:** possible, but a bug could damage a repository.
- **SQLite index:** notes on disk are already the source of truth; a second copy can go stale.

## Building on NixOS

The Blood toolchain is a normal Linux binary and needs Clang, neither of which works out of
the box on NixOS. Two files handle this:

- `blood-env.nix`: an environment with Clang 19, lld, glibc and git
- `dev`: runs a command inside it, building it the first time

```sh
./dev blood check                   # type check
./dev blood test                    # run tests
./dev blood build vein.main -o build/vein # build the program
```

Both work. The built program also runs outside the environment, because it links to Nix's own glibc.

### Slow connections

`blood pkg lock` clones Blood's whole repository and gives up after 120 seconds. If that
happens, make a small partial clone of the v0.0.28 tag holding the packages we use and every
`package.blood`, and put it in
`~/.cache/vein/blood-v0.0.28`, where `./dev` picks it up. One is already there on this machine. The lock file still records the
official address and commit.

## Phase 0 answers

| Question | Answer |
|---|---|
| Does the program run outside the Nix environment? | Yes |
| Is `tui`'s multi-line input good enough? | Mostly. About 0.5 ms per key with 5,000 lines in a debug build. It must be told its size to follow the cursor, and it does not wrap long lines |
| Can the TUI run `git` without disturbing the screen? | Yes |
| Which capabilities are needed? | Recorded in `package.blood` |
| Does the `git` package read repositories made by git 2.56.1? | Yes, tested with real repositories |
| Can `md.to_ansi` be shown inside a `tui` pane? | Not needed: the preview reads parser events instead |

Vein therefore has its own editor (`editor.blood`). It does not use `ui.doc.Document`, which keeps
only 64 undo steps and does not group typed letters.

## Where to look things up

- `~/.blood/toolchains/v0.0.28/share/guide/`: language and library guides
- `~/.blood/toolchains/v0.0.28/share/skill/std.sig`: standard library signatures
- `~/.blood/toolchains/v0.0.28/share/skill/pkg.sig`: package signatures
