# Vein

A note-taking app for the terminal, in the spirit of Obsidian, written in
[Blood](https://github.com/anomalyco/blood). Notes are plain Markdown files in a folder, linked
with `[[wiki links]]`, and every save is a git commit you can look back at.

## Build and run

On NixOS, with the Blood 0.0.28 toolchain in `~/.blood`:

```sh
./dev blood build vein.main -o build/vein
build/vein ~/notes
```

The first build downloads Clang. [tech.md](tech.md) explains the setup, and what to do on a slow
connection.

To record versions, git needs your name and email:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Without them notes are still saved, but no versions are recorded.

## Keys

| Key | Action |
|---|---|
| `Ctrl+S` | Save, and record a version |
| `Ctrl+G` | History: compare and restore versions |
| `Ctrl+E` | Preview |
| `Ctrl+Z` / `Ctrl+Y` | Undo / redo |
| `[[` | Start a link; arrows choose a note, `Enter` accepts |
| `Ctrl+O` | Follow the link under the cursor |
| `Ctrl+B` | Choose a note that links here |
| `Ctrl+P` | Open a note by name |
| `Ctrl+F` | Search the text of all notes |
| `Ctrl+T` | Find notes by `#tag` |
| `Ctrl+N` / `Ctrl+D` | New note / today's note |
| `Ctrl+R` | Rename a note, and the links to it |
| `Delete` | Delete the note selected in the list |
| `Tab` / `Esc` | From the list to the note / back |
| `F1` | Help |
| `Ctrl+Q` | Quit |

## Good to know

- Vein commits only the notes it changes. It never pushes, pulls or rewrites history.
- To bring back a deleted note, make one with the same name, open its history and restore.
- Changes made by other programs to links show up after a restart.

## Development

```sh
./dev blood test
```

[spec.md](spec.md) says what Vein does, [architecture.md](architecture.md) how it is built,
[tasks.md](tasks.md) what is left, and [progress.md](progress.md) what happened so far.
