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
- [ ] 1.4 App layout: file tree, editor, status bar
- [ ] 1.5 Open a note from the tree
- [ ] 1.6 Edit and save, with unsaved marker
- [ ] 1.7 New note (module done, no screen yet)
- [ ] 1.8 Quick open (matching done, no screen yet) with fuzzy matching
- [ ] 1.9 Confirm dialogs: quit with unsaved changes, file changed on disk
- [ ] 1.10 Wrap long lines in the editor (`tui` input only scrolls sideways)

## Phase 2: Git tracking

- [ ] 2.1 `history`: detect a repository; offer to create one (module done, prompt not yet)
- [x] 2.2 `history`: commit a single note, leaving other changes alone
- [ ] 2.3 Commit on save; show result or error in the status bar
- [ ] 2.4 Handle failures: git missing, no name/email set, timeout
- [x] 2.5 `history`: list versions of a note
- [ ] 2.6 History screen with changes for the selected version
- [ ] 2.7 View a full old version
- [ ] 2.8 Restore an old version into the editor

## Phase 3: Linking

- [x] 3.1 `links`: find wiki links, ignoring code
- [x] 3.2 `links`: resolve names, paths, headings and duplicates
- [ ] 3.3 Backlink index, updated on save (index done, not connected yet)
- [ ] 3.4 Backlinks pane
- [ ] 3.5 Follow the link under the cursor; offer to create missing notes
- [ ] 3.6 Full-text search (module done, no screen yet)
- [ ] 3.7 Markdown preview

## Phase 4: Polish

- [ ] 4.1 Rename a note and update links to it, as one commit
- [ ] 4.2 Delete a note, recoverable from history
- [ ] 4.3 Tags
- [ ] 4.4 Daily note
- [ ] 4.5 Link autocomplete after `[[`
- [ ] 4.6 Help screen and README

## Phase 5: Desktop window

- [ ] 5.1 Get Blood's `ui` checklist example running on NixOS
- [ ] 5.2 Decide whether to go ahead, and write its own plan
