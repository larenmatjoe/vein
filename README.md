<div align="center">

# Vein

**Linked Markdown notes in your terminal, with git built in.**

![Blood 0.0.28](https://img.shields.io/badge/Blood-0.0.28-7d2a36)
![Linux x86-64](https://img.shields.io/badge/Linux-x86--64-7d2a36)
![Notes: plain Markdown](https://img.shields.io/badge/notes-plain_Markdown-7d2a36)

[Why Vein](#why-vein) · [Features](#features) · [Installation](#installation) · [Running](#running) · [Usage](#usage) · [Development](#development)

<img src="docs/images/hero.gif" width="860" alt="Opening a note, linking it to another with [[, saving a version, following the link and previewing it">

</div>

Vein is a note-taking app that runs in your terminal. You write notes, link them to each other, and find
them again. Every time you save, Vein keeps that version, so you can always see what a note said before
and bring it back, even after deleting it.

Your notes are ordinary Markdown files in an ordinary folder. There is no account, no database and no
lock-in: any other program can open them, and they are still yours if you stop using Vein.

## Why Vein

**It is useful if you** work in a terminal and want your notes there too, for example to:

- keep a work log or a daily journal
- build up notes on a subject, linked like a small wiki
- collect to-dos inside the notes they belong to, and see them all on one screen
- write something long without fear of losing an earlier version
- read and edit notes on a server over SSH

### How it is different

**Vim and Neovim** are editors for any kind of text, above all code. They can become a notes app with
plugins and some setup. Vein is only for notes, and links, history, tasks and search work from the first
start. The keys are also simple: you just type, and `Ctrl+S` saves.

**Obsidian** is a full desktop and mobile app with a large choice of plugins. Vein brings its central
idea, linked Markdown notes, to the terminal, and records every save in git without a plugin.

| | Vein | Vim / Neovim | Obsidian |
|---|---|---|---|
| Made for | Notes | Any text, mostly code | Notes |
| Runs in | Terminal | Terminal | Desktop and mobile app |
| `[[links]]` and backlinks | Built in | With plugins | Built in |
| Earlier versions of a note | Every save, in git | With plugins, or git by hand | Snapshots at intervals, or git with a plugin |
| When each line last changed | Built in | With plugins | With a plugin |
| Tasks from all notes, by date | Built in | With plugins | With a plugin |
| Setup before taking notes | At most two questions | Choosing and setting up plugins | None |
| Plugins and themes | No | Very many | Very many |
| Source code | Open (MIT) | Open | Closed |

### When another tool fits better

- **Vim or Neovim** if you want modal editing, code tools, or to change how everything works.
- **Obsidian** if you want a phone app, images in your notes, a graph view or plugins.

You do not have to choose: all of them can use the same folder. Vein shows changes that other programs
make within about 2 seconds, and never replaces text you have not saved.

## Features

- **Links:** `[[links]]` connect notes, and each note shows which others link to it.
- **History:** every save is a version you can compare, name and restore.
- **Tasks:** every `- [ ]` from all your notes, on one screen.
- **Search:** full text, note names and `#tags`.
- **Preview and PDF:** read a note formatted, or export it.
- **Daily notes:** today's note is one key away.
- **Works beside other programs:** edit a note elsewhere, and Vein shows the change.

### Every save is a version

`Ctrl+G` shows what changed and when. Give a version a name, or put it back into the editor.

<div align="center">
<img src="docs/images/history.gif" width="760" alt="Looking through the versions of a note, naming one and restoring it">
</div>

<table>
<tr>
<td width="50%"><img src="docs/images/line-dates.png" alt="A note with the date each line last changed"></td>
<td width="50%"><img src="docs/images/all-notes.png" alt="Recent changes in all notes, with tabs for deleted notes and this day in earlier years"></td>
</tr>
<tr>
<td align="center">When each line last changed</td>
<td align="center">Recent changes and deleted notes, in the whole folder</td>
</tr>
</table>

### Tasks from all your notes

`Ctrl+K` gathers them by date. Ticking one changes its note.

<div align="center">
<img src="docs/images/tasks.gif" width="760" alt="Tasks grouped by overdue, today, later and no date; one is ticked, and another is opened in its note">
</div>

### Search everything

`Ctrl+F` searches the text of all notes as you type.

<div align="center">
<img src="docs/images/search.png" width="760" alt="Search results for the word soil, with each match highlighted">
</div>

### Preview, then PDF

`Ctrl+E` shows the note formatted. `P` makes a PDF beside it.

<table>
<tr>
<td width="50%"><img src="docs/images/preview.png" alt="A note shown formatted in the terminal"></td>
<td width="50%"><img src="docs/images/pdf.png" alt="The same note as a PDF page"></td>
</tr>
<tr>
<td align="center">In the terminal</td>
<td align="center">As a PDF</td>
</tr>
</table>

## Installation

### Download

For Linux on x86-64 with glibc 2.36 or newer, such as Debian 13, Ubuntu 24.04 or Fedora 45:

```sh
curl -LO https://github.com/larenmatjoe/vein/releases/download/v0.1.0/vein-0.1.0-linux-x86_64.tar.gz
tar xzf vein-0.1.0-linux-x86_64.tar.gz
install -Dm755 vein-0.1.0-linux-x86_64/vein ~/.local/bin/vein
```

`~/.local/bin` must be in your `PATH`. Install git to record versions, and [Typst](https://typst.app) to
make PDFs. All versions are on the [releases page](https://github.com/larenmatjoe/vein/releases).

The download does not start on NixOS or on older systems such as Rocky Linux 9. Build from source there.

### Build from source

Vein is written in [Blood](https://github.com/anomalyco/blood), a young language that is still changing,
so this project uses exactly version 0.0.28.

#### What you need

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

#### Build and install

In the project folder:

```sh
./install.sh
```

This builds Vein and puts it in `~/.local/bin`. Use `./install.sh FOLDER` for another place. The first
build downloads what it needs, which can take long on a slow connection. If fetching Blood's packages
times out, see [docs/tech.md](docs/tech.md#slow-connections).

On NixOS, keep the project folder: its `.blood-env` link stops Nix from cleaning up libraries that the
installed program uses.

### Update or remove

**To update,** download the new release, or get the new code and run `./install.sh` again. **To remove
Vein,** delete `~/.local/bin/vein`. Your notes are not touched.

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
- When another program changes your notes, Vein shows it within about 2 seconds. Text you have not
  saved is never replaced: Vein says so, and asks when you save.
- If another program deletes the note you have open, its text stays. `Ctrl+S` brings the note back.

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
LICENSE              MIT
src/
  main.blood         starts the program
  core/              notes, links, search, git and PDF
  screens/           the app, the editor and every other screen
docs/                see below; images/ has the pictures on this page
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
| [tasks.md](docs/tasks.md) | What is done and what is left |
| [progress.md](docs/progress.md) | What happened so far |

## License

[MIT](LICENSE)
