# Vein: Tasks

Work top to bottom. Tests are part of each task. `[ ]` to do, `[x]` done.

## Phase 0: Prove the stack

- [x] 0.1 Build the Nix environment; `./dev blood --version` works
- [x] 0.2 Pin the toolchain and add `tui`, `git`, `diff`, `fuzzy`
- [x] 0.3 Smallest TUI: shows text, resizes, quits, restores the terminal
- [x] 0.4 Try multi-line input with a 5,000-line note
- [x] 0.5 Run the `git` program from Blood while the TUI is open
- [x] 0.6 Read a real repository's log with the `git` package
- [x] 0.7 Answer the unknowns in tech.md and adjust the plan

## Phase 1: Notes

- [x] 1.1 `vault`: list notes, skipping hidden files
- [x] 1.2 `vault`: read, atomic write, create
- [x] 1.3 `vault`: detect that a file changed on disk
- [x] 1.4 App layout: file tree, editor, status bar
- [x] 1.5 Open a note from the tree
- [x] 1.6 Edit and save, with unsaved marker
- [x] 1.7 New note
- [x] 1.8 Quick open with fuzzy matching
- [x] 1.9 Confirm dialogs: quit with unsaved changes, file changed on disk
- [x] 1.10 Wrap long lines in the editor (`tui` input only scrolls sideways)

## Phase 2: Git tracking

- [x] 2.1 `history`: detect a repository; offer to create one
- [x] 2.2 `history`: commit a single note, leaving other changes alone
- [x] 2.3 Commit on save; show result or error in the status bar
- [x] 2.4 Handle failures: git missing, no name/email set, timeout
- [x] 2.5 `history`: list versions of a note
- [x] 2.6 History screen with changes for the selected version
- [x] 2.7 View a full old version
- [x] 2.8 Restore an old version into the editor

## Phase 3: Linking

- [x] 3.1 `links`: find wiki links, ignoring code
- [x] 3.2 `links`: resolve names, paths, headings and duplicates
- [x] 3.3 Backlink index, updated on save
- [x] 3.4 Backlinks pane
- [x] 3.5 Follow the link under the cursor; offer to create missing notes
- [x] 3.6 Full-text search
- [x] 3.7 Markdown preview

## Phase 4: Polish

- [x] 4.1 Rename a note and update links to it, as one commit
- [x] 4.2 Delete a note, recoverable from history
- [x] 4.3 Tags
- [x] 4.4 Daily note
- [x] 4.5 Link autocomplete after `[[`
- [x] 4.6 Help screen and README

## Phase 5: Tasks, PDF export, more from git

- [x] 5.1 Tasks: find every `- [ ]` in the vault, group by date, tick one as a commit
- [x] 5.2 Export a note to PDF with the `typst` program
- [x] 5.3 Vault history: recent changes, deleted notes (with restore), on this day
- [x] 5.4 Line dates: when each line of a note was last changed
- [x] 5.5 Named versions
- [x] 5.6 Connect all of it to the app, with keys, help and README
- [x] 5.7 Ask for the git name and email when they are missing, and set them

## Phase 6: Changes from other programs

- [x] 6.1 `watcher`: notice added, changed and deleted notes, checking every 2 seconds
- [x] 6.2 Load the open note again, protect unsaved text, keep links up to date
- [x] 6.3 Refresh tasks and search while they are open
- [x] 6.4 Check it in the real program, and update the documents
