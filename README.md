# Vein

A note-taking app for the terminal, in the spirit of Obsidian, with git built in.

- Notes are plain Markdown files in a normal folder. No database, no lock-in.
- Every save is recorded in git, so you can look back, compare, restore and undelete.
- `[[links]]` connect notes, and each note shows which others link to it.
- Tasks from all notes on one screen, tags, daily notes, full-text search, preview and PDF export.

Vein is written in [Blood](https://github.com/anomalyco/blood), a young language that is still changing,
so this project uses exactly version 0.0.28.

```
vein             ideas/blood.md ●
▾ ideas         │ # Blood
    blood       │
    editor      │ A systems language. See [[editor]] for the first project.
▸ journal       │
  readme        │ - [ ] read the guide due:2027-01-05
                │
                │ Backlinks (1)   ^B to choose
                │ readme.md  started learning [[blood]]
Saved as version 8fdcb05     F1 help  ^S save  ^P open  ^F find  ^E view  ^G history  ^Q quit
```

## Installation

### What you need

| | For | How to get it |
|---|---|---|
| Linux, x86-64 | | Tested on NixOS, Debian 13 and Fedora 45. Blood also supports arm64 and macOS, but Vein was not tried there |
| Blood 0.0.28 | Building | `curl -fsSL https://blood-lang.org/install.sh \| sh`. Blood fetches the version this project asks for |
| [Nix](https://nixos.org), or Clang 16 or newer | Building | With Nix, `./dev` gets Clang by itself. This is the only way on NixOS |
| git | Recording versions | Your system's packages |
| [Typst](https://typst.app) | PDF export (optional) | On NixOS, add `typst` to your packages. Debian and Fedora have no package: use the [download](https://github.com/typst/typst/releases) |

Without git, Vein still edits and saves notes, but keeps no versions.

On Debian and Fedora, this gets everything except Typst:

```sh
sudo apt install clang git curl ca-certificates     # Debian
sudo dnf install clang git curl                     # Fedora
curl -fsSL https://blood-lang.org/install.sh | sh
```

### Install

In the project folder:

```sh
./install.sh
```

This builds Vein and puts it in `~/.local/bin`. Use `./install.sh FOLDER` for another place. The first
build downloads what it needs, which can take long on a slow connection. If fetching Blood's packages
times out, see [docs/tech.md](docs/tech.md#slow-connections).

On NixOS, keep the project folder: its `.blood-env` link stops Nix from cleaning up libraries that the
installed program uses.

**To update,** get the new code and run `./install.sh` again. **To remove Vein,** delete
`~/.local/bin/vein`. Your notes are not touched.

## Running

```sh
vein ~/notes     # open a folder of notes
vein             # open the current folder
vein --help
```

The folder must exist. The first time, Vein may ask two things:

1. **Track changes with git?** `Y` creates a git repository in the folder. `N` goes on without versions.
2. **Your name and email,** if git does not have them. They are set for this folder only.

## Usage

### First steps

1. `Ctrl+N`, type `ideas/first`, `Enter`. This makes the note `ideas/first.md`.
2. Write something. Type `[[` to link to another note, and choose it with the arrows and `Enter`.
3. `Ctrl+S` saves the note and records a version.
4. `Ctrl+G` shows its versions. Choose one with the arrows; `R` puts it back into the editor.
5. `Ctrl+Q` quits. Vein asks first if something is not saved.

`F1` shows all keys.

### Keys

**Notes**

| Key | Action |
|---|---|
| `Ctrl+N` / `Ctrl+D` | New note / today's note, `journal/YYYY-MM-DD.md` |
| `Ctrl+P` | Open a note by part of its name |
| `Ctrl+S` | Save, and record a version |
| `Ctrl+Z` / `Ctrl+Y` | Undo / redo |
| `Ctrl+R` | Rename a note, and the links to it |
| `Delete` | Delete the note selected in the list |
| `Tab` / `Esc` | From the list to the note / back |
| `Ctrl+Q` | Quit |

**Finding your way**

| Key | Action |
|---|---|
| `[[` | Start a link |
| `Ctrl+O` | Follow the link under the cursor, or make the note it names |
| `Ctrl+B` | Choose a note that links here |
| `Ctrl+F` | Search the text of all notes |
| `Ctrl+T` | Find notes by `#tag` |

**Tasks** (`Ctrl+K`): every `- [ ]` in your notes, grouped by overdue, today, later and no date

| Key | Action |
|---|---|
| `Space` | Tick the task, or untick it, in its note |
| `Enter` | Open the note at the task |
| `A` | Show or hide done tasks |

Give a task a date with `- [ ] pay rent due:2027-01-05`, or `📅 2027-01-05` as in Obsidian Tasks.

**Preview** (`Ctrl+E`): `P` makes a PDF beside the note

**History** (`Ctrl+G`)

| Key | Action |
|---|---|
| `Enter` | Whole text, or only the changes |
| `R` | Put this version back into the editor. `Ctrl+S` keeps it |
| `N` | Name this version, for example "sent to editor" |
| `L` | When each line last changed |
| `A` | All notes: `1` recent changes, `2` deleted notes, `3` this day in earlier years |

To bring back a deleted note: `Ctrl+G`, `A`, `2`, choose it, `R`.

### Good to know

- Vein commits only the notes it changes. It never pushes, pulls or rewrites history.
- PDFs are not committed.
- Version names are git tags under `vein/`. Vein never pushes them, but `git push --tags` would.
- Folders cannot be renamed or deleted in Vein.
- When another program changes the links in your notes, backlinks show that after a restart.

### If something goes wrong

| Message | What to do |
|---|---|
| `git does not know your name and email` | Start Vein again and answer the two questions |
| `typst is not installed` | Install Typst. Everything else works without it |
| `the repository is locked` | Another git command is running. Save again when it is done |
| `The file changed` | Another program changed the note. Choose which text to keep |

## Project layout

```
README.md
install.sh           builds and installs Vein
dev                  runs a command with everything Blood needs
blood-env.nix        what that is, for Nix
package.blood        packages Vein uses, and what each may do
package.lock         their exact versions
src/
  main.blood         starts the program
  core/              notes, links, search, git and PDF
  screens/           the app, the editor and every other screen
docs/                see below
build/               the built program (not in git)
```

The tests of `name.blood` are in `name_tests.blood` beside it.

## Development

```sh
./dev blood test                              # run all tests
./dev blood check                             # only check the types
./dev blood build vein.main -o build/vein     # build without installing
```

The tests need git and Typst. `./dev` provides both when you have Nix. Without Typst, the six tests that
make a PDF fail.

| Document | What is in it |
|---|---|
| [spec.md](docs/spec.md) | What Vein does, in detail |
| [architecture.md](docs/architecture.md) | How it is built |
| [tech.md](docs/tech.md) | The tools it uses, and why |
| [plan.md](docs/plan.md) | Goals and phases |
| [tasks.md](docs/tasks.md) | What is done and what is left |
| [progress.md](docs/progress.md) | What happened so far |
| [research.md](docs/research.md) | Ideas for what to add |
