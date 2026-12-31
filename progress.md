# Vein: Progress log

Newest first. What was done, what was learned, and what changed because of it.
Task status lives in [tasks.md](tasks.md); each finished task gets its own commit.

## 2026-12-31: Phase 0 started

**0.1 Build environment: in progress**
- The Nix environment needs 216 MiB of Clang and LLVM. The cache was serving roughly
  100-150 KB/s, so the first build is slow. Later builds reuse it.

**Learned from Blood's own source (v0.0.28), not yet run**
- `tui` needs `allow_ffi`, the `.Env` capability, and a `Grant` for `terminal`.
- In multi-line input, plain Enter means "submit". Vein's editor has to turn that into a new line.
- The `git` package is marked "early" and described as reading repositories only, which
  supports using the `git` program for writes.

**Repository**
- Commits use the address Laren chose, set for this repository only. The first commits were rewritten to match, before anything was pushed.
