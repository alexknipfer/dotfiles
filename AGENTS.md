# AGENTS.md

## Repository

Personal dotfiles for macOS and Linux. Each top-level directory is one area of
configuration: `cursor`, `dash`, `ghostty`, `install`, `kitty`, `mise`, `nvim`,
`opencode`, `rex`, `scripts`, `tmux`, `zed`, and `zsh`. Symlinks are created
from the `links.prop` files by `install/bootstrap` (macOS) and `install/linux`
(Debian/Ubuntu). See `README.md` for install instructions.

## Commits

Commit subjects use an area prefix followed by a short, lowercase description:

```
<area>: <description>
```

For example:

```
nvim: add markdown preview plugin
zsh: remove hardcoded home directory for pnpm
opencode: create plan file when using plan agent
```

Rules:

- Use the top-level directory name as the area, all lowercase. Always write
  `nvim`, never `neovim`.
- Write the description in the imperative mood and start it lowercase. No
  trailing period.
- Do not use Conventional Commits prefixes (`feat:`, `fix:`, `chore:`, ...).
  Those words only appear in branch names.
- Keep the subject to one line. No body for routine config tweaks; add a single
  sentence body only when the change needs context (for example, the reason a
  workaround exists).
- For changes that do not belong to one area (root files, repo-wide updates),
  use a plain lowercase subject without a prefix, such as `add linux install
  script` or `update ignore`.
- One logical change per commit. Split unrelated edits, and keep dependency or
  plugin bumps as their own commit (`nvim: update plugins`).
- Leave generated or ignored files out of commits, such as `nvim/lazy-lock.json`,
  `scripts/browse`, and `.DS_Store`. Stage explicit paths instead of using
  `git add -A`.
- Merge commits keep git's default message; do not rewrite them.

## Branches

`master` is the default branch. Do work on a branch named `<prefix>/<slug>`:

- `feat/<slug>` for new configuration or functionality (for example,
  `feat/opencode-commit-command`)
- `task/<slug>` for maintenance or refactors (for example, `task/use-vim-pack`)
- `fix/<slug>` for bug fixes

Push with `git push -u origin <branch>` the first time, then `git push`. Do not
force-push.
