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
| Markdown preview | `md` | `md.to_ansi(text, width)` renders for terminals |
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
./dev blood build vein.main -o vein # build the program
```

Neither has been tested yet. The same approach did work for `hello` and `wordfreq`.

## Unknowns to settle in phase 0

These come from reading signatures and guides, not from running code.

- [ ] Does the built program run outside the Nix environment, or only inside it?
- [ ] Is `tui`'s multi-line input good enough for long notes (scrolling, wrapping, speed)?
- [ ] Can the TUI run `git` without disturbing the screen?
- [ ] Which capabilities (`.Fs`, `.Process`, `.Tty` and so on) does each package need?
- [ ] Does the `git` package read repositories created by the installed git version?
- [ ] Can `md.to_ansi` output be shown inside a `tui` pane, or must we convert it?

If the multi-line input falls short, the fallback is our own editor widget over
`ui.doc.Document`, which already provides text, edits and undo.

## Where to look things up

- `~/.blood/toolchains/v0.0.28/share/guide/`: language and library guides
- `~/.blood/toolchains/v0.0.28/share/skill/std.sig`: standard library signatures
- `~/.blood/toolchains/v0.0.28/share/skill/pkg.sig`: package signatures
