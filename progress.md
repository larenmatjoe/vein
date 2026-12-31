# Vein: Progress log

Newest first. What was done, what was learned, and what changed because of it.
Task status lives in [tasks.md](tasks.md); each finished task gets its own commit.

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
