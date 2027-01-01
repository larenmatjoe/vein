# Vein: Progress log

Newest first. What was done, what was learned, and what changed because of it.
Task status lives in [tasks.md](tasks.md); each finished task gets its own commit.

## 2027-01-01: Version 0.2.0

Noticing changes from other programs is the main news. The download was used in clean containers of
Debian 13, Ubuntu 24.04 and Fedora 45, where it saved a version and showed changes made from outside.

## 2027-01-01: Changes from other programs

Notes that other programs add, change or delete now show up within about 2 seconds, without a restart.
345 tests pass, and the built program was driven through a pseudo-terminal while a script changed the
notes, also the way vim replaces files.

- **No background task:** the first plan had one. `tui`'s own timer turned out to be enough, and with
  nothing to stop, `Ctrl+Q` still ends Vein in under 10 ms.
- **Cost:** no measurable CPU time in 10 idle seconds. 500 new notes at once were listed and linked at
  the next check, and keys still answered in under 10 ms.
- **Found in review:** the text of a deleted note could be lost if Vein was just asking about it or if
  an empty file took its place, and a folder that went away was not watched again. Fixed, with tests.

## 2026-12-31: Tested on Debian 13 and Fedora 45

In clean containers, following the README as an ordinary user and without Nix: `install.sh` worked, all
300 tests passed (Debian: git 2.47.3, Clang 19; Fedora: git 2.98.0, Clang 23; Typst 0.15.1 on both), and the installed program was used from an empty
folder. Neither has a Typst package, so the README now says where to get it.

## 2026-12-31: Files arranged in folders

Source is in `src/core` and `src/screens`, documents in `docs`. No module was renamed. `install.sh`
builds Vein and puts it in `~/.local/bin`. The README now covers installing, running and using it.

## 2026-12-31: Vein asks for the git name and email

Without them no version was recorded, and only a message after saving said so. Vein now asks on
starting and sets them for the notes' repository only, so other projects are not affected. 300 tests
pass, and it was tried in the built program from an empty folder.

## 2026-12-31: Phase 5 finished: tasks, PDF export, more from git

298 tests pass, and every new feature was used in the built program.

- **How:** four agents wrote `todo`, `export`, `activity`, and `linedates` with `names`, each in its own
  worktree. The app was connected here, one merge at a time.
- **PDF:** a note full of Typst code came out as plain text, and a file outside the vault was not read.
  Typst can load files linked inside an SVG, so SVGs that link to other files are not shown.
- **Restore:** a save result was first ignored, so "Restored" could have been wrong. Fixed.
- **Checked by breaking it:** the agents removed safeguards for ticking, escaping, naming and renamed
  notes, and tests failed each time.
- **Limits:** quotes and lists nested more than 8 deep are flattened in PDFs; the app waits while Typst
  runs; ticking a repeating task does not make the next one.

## 2026-12-31: Phase 4 finished

Rename, delete, tags, daily notes, link suggestions, help and a README. 202 tests pass, and each
feature except tags was also used in the built program on real files.

- **Renames and history:** history used to stop at a rename, which would have made a renamed note
  look new. It now follows the note to its old name.
- **Renaming links:** a rename can also make another note's name ambiguous. Links to that note are
  changed to its full path, so they keep their meaning.
- **Deleting:** refused when the text cannot be recorded first.

## 2026-12-31: Phase 3 finished

Links, backlinks, full-text search and a Markdown preview. 184 tests pass, and every feature was
used in the built program on real files.

- **How it was built:** two agents made the search and preview screens in their own worktrees, while
  links and backlinks went into the main app. Each screen was then reviewed and connected.
- **Speed (release build):** under 1 ms per key when searching 1,000 notes of 100 lines, and about
  2 ms to render a 5,000-line note.
- **Line breaks:** the preview keeps single line breaks, as Obsidian does by default.
- **Known gap:** links and backlinks are read at startup and on save, so changes made by other
  programs show up after a restart. (Closed on 2027-01-01.)

## 2026-12-31: Phase 2 finished

Every save is now a git commit, and old versions can be viewed, compared and restored. 135 tests
pass, five of them running the app with real git. Removing two safeguards made four of those five
fail, as they should.

- **Text from before Vein:** the first save of an existing note would have recorded only the new
  text. Vein now commits the old text first, so it can always be restored.
- **Failed commits:** the note is still saved. When quitting, Vein stays open to show the reason.
- **Identity:** git needs a name and email to commit. A new vault without them saves notes but
  records nothing, and the status bar says so.

## 2026-12-31: Phase 1 finished

Vein can now open a folder, browse and edit its notes, and save them. 128 tests pass, and the
built program was driven through a pseudo-terminal on real files. Git is not connected yet.

- **Own editor:** Blood's text input does not wrap lines, and its document type keeps only 64 undo
  steps, one per letter. `editor.blood` wraps between words and undoes a word at a time.
- **Ctrl+C:** `tui` quits on it at once by default. Vein asks about unsaved changes first.
- **Reloading:** taking the version on disk can be undone with Ctrl+Z.
- **Mouse:** left to the terminal, so text can still be selected and copied.

## 2026-12-31: Phase 0 finished, core modules written

104 tests pass. The app opens, edits text, runs git, resizes, and quits cleanly in a
pseudo-terminal. It cannot open or save files yet.

- **Modules:** three agents drafted `vault` and `search`, `links`, and `history` in parallel while
  the toolchain downloaded, so parts of phases 1 to 3 are done early. None is connected to the
  screen yet.
- **Permissions:** `write_atomic`, the planned way to save, resets file permissions and could
  expose a private note. Saving uses `Fs.write` instead, and a test covers it.
- **Linked notes:** saving a symbolic link would replace it, so Vein refuses.
- **Scrolling:** the test with 5,000 lines showed the editor did not follow the cursor. Fixed.
- **Wrapping:** the `tui` input does not wrap long lines. Added as task 1.10.
- **Packages:** Blood's package download timed out on this connection; see tech.md.

## 2026-12-31: Phase 0 started

**0.1 Build environment**
- The Nix environment needs 216 MiB of Clang and LLVM. The cache was serving roughly
  100-150 KB/s, so the first build is slow. Later builds reuse it.

**Learned from Blood's own source (v0.0.28)**
- `tui` needs `allow_ffi`, the `.Env` capability, and a `Grant` for `terminal`.
- In multi-line input, plain Enter means "submit". Vein's editor has to turn that into a new line.
- The `git` package is marked "early" and described as reading repositories only, which
  supports using the `git` program for writes.

**Repository**
- Commits use the address Laren chose, set for this repository only. The first commits were rewritten to match, before anything was pushed.
