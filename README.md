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

To record versions, git needs your name and email. If it has none, Vein asks when it starts and sets
them for that notes folder only. To set them for everything you use git for:

```sh
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Without them notes are still saved, but no versions are recorded.

## Keys

| Key | Action |
|---|---|
| `Ctrl+S` | Save, and record a version |
| `Ctrl+G` | History: compare and restore versions. There: `N` names a version, `L` shows when each line last changed, `A` shows all notes |
| `Ctrl+E` | Preview. There: `P` makes a PDF |
| `Ctrl+K` | Tasks: every `- [ ]` in your notes. `Space` ticks one |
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
- To bring back a deleted note: `Ctrl+G`, `A` (not needed when no note is open), `2`, then `R`.
- A task can have a due date: `- [ ] pay rent due:2027-01-05`, or `📅 2027-01-05`.
- PDFs need the [Typst](https://typst.app) program. On NixOS, add `typst` to your packages. The PDF
  goes beside the note, and Vein does not commit it.
- Version names are git tags under `vein/`. Vein never pushes them, but `git push --tags` would.
- Changes made by other programs to links show up after a restart.

## Development

```sh
./dev blood test
```

[spec.md](spec.md) says what Vein does, [architecture.md](architecture.md) how it is built,
[tasks.md](tasks.md) what is left, and [progress.md](progress.md) what happened so far.
