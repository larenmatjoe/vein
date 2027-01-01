# Vein: Spec

What the app does, from the user's side. How it is built is in
[architecture.md](architecture.md).

## Starting

```
vein [FOLDER]      open FOLDER as the vault (default: current folder)
```

If the folder is not in a git repository, Vein asks whether to create one. Answering no
still opens the vault, with tracking off and the status bar saying so.

## Main screen

```
┌ Notes ───────────┬ ideas/blood.md ● ────────────────────────────┐
│ ▾ ideas          │ # Blood                                       │
│     blood.md     │                                               │
│     editor.md    │ A systems language. See [[editor]] for the    │
│ ▸ journal        │ first project.                                │
│   readme.md      │                                               │
│                  ├ Backlinks (2) ───────────────────────────────┤
│                  │ readme.md        "started learning [[blood]]" │
│                  │ ideas/editor.md  "written in [[blood]]"       │
├──────────────────┴───────────────────────────────────────────────┤
│ main · last saved 2 min ago          ^S save  ^P open  ^G history │
└──────────────────────────────────────────────────────────────────┘
```

`●` means unsaved changes.

## History screen

```
┌ History: ideas/blood.md ─┬ Changes in this version ──────────────┐
│ > today 14:02   Update   │   # Blood                              │
│   today 11:40   Update   │ - A language.                          │
│   30 Dec 20:13  Create   │ + A systems language. See [[editor]]   │
│                          │ + for the first project.               │
├──────────────────────────┴───────────────────────────────────────┤
│ Enter view full version    R restore    Esc back                  │
└──────────────────────────────────────────────────────────────────┘
```

## Keys

| Key | Action | Phase |
|---|---|---|
| `Ctrl+S` | Save, and commit | 1, 2 |
| `Ctrl+N` | New note | 1 |
| `Ctrl+P` | Open note by fuzzy name | 1 |
| `Ctrl+Z` / `Ctrl+Y` | Undo / redo | 1 |
| `Tab` | Move between panes (in the editor, inserts spaces; `Esc` leaves it) | 1 |
| `Ctrl+Q` | Quit; asks if there are unsaved changes | 1 |
| `Ctrl+G` | History of the current note | 2 |
| `Ctrl+O` | Follow the link under the cursor | 3 |
| `Ctrl+F` | Search the text of all notes | 3 |
| `Ctrl+E` | Toggle Markdown preview | 3 |
| `Ctrl+B` | Choose a backlink | 3 |
| `Ctrl+R` | Rename the open or selected note | 4 |
| `Delete` | Delete the note selected in the list | 4 |
| `Ctrl+D` | Today's note, `journal/YYYY-MM-DD.md` | 4 |
| `Ctrl+T` | Find notes by tag | 4 |
| `F1` | Help | 4 |

## Rules

### Notes
- A note is any `.md` file in the vault. Hidden files and folders, including `.git`, are skipped.
- Files are saved exactly as typed; Vein never reformats a note.
- If a file changed on disk since it was opened, saving asks first: overwrite, reload or cancel.
- A note that is a symbolic link can be read, but saving it is refused with a message.
- Saving keeps the file's permissions.
- A file that is not valid UTF-8 is listed but not opened for editing.

### Changes from other programs

Vein checks every 2 seconds.

| Change | What Vein does |
|---|---|
| Note added, deleted or renamed | Updates the note list, links and backlinks |
| Open note changed, nothing unsaved | Loads it again, keeping the cursor's place. `Ctrl+Z` undoes that |
| Open note changed, unsaved text | Leaves the text alone and says so. Saving asks: overwrite, reload or cancel |
| Open note deleted | Keeps the text as unsaved, so `Ctrl+S` brings the note back |
| Tasks or search open | Reads the notes again, keeping the selection |

- Renaming the open note elsewhere counts as deleting it and adding another.
- These changes are not committed when they happen, but just before the next save of that note.
- If changes cannot be noticed, the status bar says why, and everything else works.
- If the whole folder goes away, the list and the open text stay, and watching goes on when it is back.
- History, line dates and the all-notes screen do not change while they are open. Notes that are links
  to files outside the vault are not watched.

### Links
- `[[name]]` matches a note by file name without `.md`, ignoring case.
- `[[folder/name]]` matches by path. `[[name|text]]` shows `text`.
- `[[name#heading]]` opens the note at that heading. `[[#heading]]` stays in the same note.
- If several notes share a name, Vein lets you pick.
- Following a link to a missing note offers to create it.
- Links inside code blocks and inline code are ignored.

### Renaming and deleting
- Renaming changes every link that would otherwise break or mean another note, in one commit.
- Renaming never replaces another note, and needs saved changes first.
- Deleting asks first. With tracking on, a note whose text cannot be recorded is not deleted.
- Folders cannot be renamed or deleted.

### Tags
- `#tag` counts in text, not in code, links or headings, and needs something other than digits.
  Tags in YAML front matter are not read.
- Choosing a tag searches for its text, so `#cat` also finds `#cats`.

### Search
- Ignores ASCII case, shows one result per line of a note, and stops at 200 with a message.
- Searches the notes as saved on disk, and says so when there are unsaved changes.

### Preview
- Shows the text in the editor, saved or not. It cannot be edited or followed from.
- Single line breaks are kept, unlike standard Markdown.
- Not shown: footnotes, callouts, maths, tags, code colours and link addresses.

### Git
- If git has no name or email, Vein asks for both on starting, or after creating the repository. It
  sets them for this repository only. `Esc` skips this until the next start.
- Saving writes the file first, then commits only that file.
- If git has not recorded what is in the file yet, because it was written outside Vein, that text
  is committed first. A save never replaces text that is not in the history.
- Saving an unchanged note creates no commit.
- Anything else staged or modified in the repository is left alone.
- If the commit fails, the note is still saved and the status bar shows the reason. When quitting,
  Vein stays open so the reason can be read; quitting again works.
- Restoring puts the old text into the editor as an unsaved change. Saving it adds a new
  commit; history is never rewritten.
- History follows a note through renames.
- Vein never pushes, pulls, resets, or switches branches.

### Tasks (`Ctrl+K`)
- A task is a Markdown list item `- [ ]` (or `*`, `+`, `1.`) outside code. `[x]` and `[X]` are done.
- A due date is `due:2027-01-05`, or `📅 2027-01-05` as the Obsidian Tasks plugin writes it.
- Open tasks are grouped: overdue, today, later, no date. Done ones are hidden until asked for.
- Ticking changes only that one character of the note, and is one commit. Nothing is written if the
  line is not what the list shows, or if the note is open with unsaved changes.

### PDF export (`P` in the preview)
- Uses the installed `typst` program; without it, Vein says so.
- Exports the text in the editor to a PDF beside the note, with the same name. Asks before
  replacing a file. Vein never commits the PDF.
- Text in a note can never act as Typst code. Nothing is downloaded.

### More from git (from the history screen, `Ctrl+G`)
- `A` all notes: recent changes in the vault, deleted notes, and "on this day" in earlier years.
  `Ctrl+G` opens this directly when no note is open.
- Restoring a deleted note never replaces an existing one, and is one commit.
- `L` line dates: when each line was last changed.
- `N` names a version. Names are git tags under `vein/`; Vein never pushes them.
