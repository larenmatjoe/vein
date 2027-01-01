# Vein: Architecture

## Shape

The core knows nothing about the screen. The terminal app is a front end over it.

```
              main            arguments, wiring, terminal setup
                │
              app             state, messages, update, draw   (TUI only)
                │
   ┌────────┬───┴────┬──────────┐
 vault    links    search    history     core: no UI
   │                             │
 files                     git package (read)
                           git program (write)
```

## Files

`src/core/` holds what works without a screen, `src/screens/` what is drawn. Folders do not change
module names: `src/core/vault.blood` is `vein.vault`. Tests are beside the file they test, as Blood's
style guide asks. The app has two test files: `app_tests` uses files in memory, `app_git_tests` real git.

One exception to the rule above: `vein.export` is in `core` but uses the Markdown preparation in
`vein.preview`, so that both treat links and front matter alike.

## Modules

| Module | Responsibility | Touches |
|---|---|---|
| `vein.main` | Parse arguments, provide real services, start the app | everything |
| `vein.app` | App state, `Msg` type, update function, drawing | `tui` |
| `vein.editor` | Note text, cursor, undo, wrapping | `tui` (drawing only) |
| `vein.timeline` | The history screen of one note | `tui`, `history` |
| `vein.linedates` | When each line of a note last changed | `tui`, `git` program |
| `vein.names` | Names for versions, kept as git tags | `git` program |
| `vein.activity` | Recent changes, deleted notes and "on this day" for the vault | `tui`, `git` program |
| `vein.todo` | Tasks from all notes | `tui`, `md`, `vault` |
| `vein.export` | Turn a note into Typst source, and that into a PDF | `md`, `preview`, `typst` program |
| `vein.finder` | The search screen | `tui`, `vault` |
| `vein.preview` | The Markdown preview | `tui`, `md`, `links` |
| `vein.vault` | List, read, write, create and rename notes; detect outside changes | filesystem |
| `vein.watcher` | Tell what other programs changed in the vault | `watch` |
| `vein.links` | Find `[[links]]` in text, resolve them, keep the backlink index | nothing (pure) |
| `vein.search` | Fuzzy file names, full-text search | `fuzzy` |
| `vein.history` | Commit a note, list its versions, read an old version, diff | `git`, `diff`, process |

`links` takes text and returns data, so it can be tested without files.

## Main data

```
Note      path, title
Vault     root folder, list of notes
LinkIndex note -> outgoing links;  note -> notes linking to it
Buffer    path, editor text, text as last read from disk, unsaved flag
Version   commit id, time, message
Screen    Main | OpenNote | Search | History | Confirm
```

## App loop

`tui` uses a state, message, update cycle:

1. A key press or finished job becomes a `Msg`.
2. `update` changes the state and may touch the core.
3. `draw` renders the state. It never reads files or runs git.

## Changes from other programs

Linux collects the changes, and `main` asks `vein.watcher` for them every 2 seconds. It does so just
before drawing, because a redraw is all that `tui`'s timer gives us; `App.draw` itself still reads no
files. There is no background task, so nothing has to be stopped when quitting.

`App.outside` lists the vault again, which also covers renamed folders, and reads the notes that were
named or are new. If changes were missed, it reads all of them.

## Saving a note

```
Ctrl+S
  1. Re-read the file; if it differs from what we loaded, ask the user
     If git has not recorded the text on disk, commit that first
  2. Write atomically, so a crash cannot leave half a note
  3. Mark the buffer saved, update the link index
  4. If tracking is on:  git add -- PATH
                         git commit -m MESSAGE --only -- PATH
  5. Show the result in the status bar
```

Step 4 can fail without undoing steps 1 to 3. `--only` keeps other staged work out of the
commit. Arguments are passed as a list, never through a shell, so unusual file names are safe.
Each git call has a timeout, and git is told not to prompt, because a prompt would corrupt
the screen.

## Reading history

1. Walk commits from `HEAD` with Blood's `git` package.
2. Look up the note's blob in each commit's tree, and compare it with the parent's.
3. Keep commits where it changed. Load a limited number at a time.
4. Produce line changes with the `diff` package.

In a commit where the note is new, a deleted note with the same text is taken as its old name, and
older commits are searched for that name.

## Backlinks

Built at startup by reading every note once, then updated for each saved note. It lives in
memory only, so there is no cache file to go stale. If a large vault makes startup slow, we
measure first and then consider a cache.

## Errors

- Core functions declare their failures; the app turns them into status bar messages.
- The terminal must be restored on every exit path.
- Text from notes is drawn with `tui`'s untrusted-text functions, so escape codes in a file
  cannot control the terminal.

## Testing

| Level | How |
|---|---|
| Links, search | Plain unit tests |
| Vault | In-memory filesystem (`std.sys.MemFs`) |
| History | Real `git` in a temporary folder |
| Screens | `tui.TestApp`: send keys, check the text on screen |
