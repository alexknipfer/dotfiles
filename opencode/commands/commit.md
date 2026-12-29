---
description: Review changes, commit in logical groups, and push
agent: build
---

Review the current repository state and recent commit style:
- Status: !`git status -s`
- Diff: !`git diff`
- Recent commits: !`git log -n 5 --oneline`
- Branches: !`git branch -a --sort=-committerdate | head -20`

1. If on the default branch (`git symbolic-ref --short refs/remotes/origin/HEAD`, falling back to `main` or `master`), create a branch first. Follow any branch naming pattern documented in `AGENTS.md`, `CONTRIBUTING.md`, or existing branch names; otherwise use `<type>/<short-slug>` such as `feat/...`, `fix/...`, or `chore/...`.
2. Group the changed files logically, then stage only the files for one group (`git add <paths>`). Do not stage `.env` or secret files, build output, or unrelated changes, and do not use `git add -A`.
3. Generate a concise, clear commit message matching the repo's commit style, and run `git commit`. Repeat steps 2–3 for each remaining group so every commit covers one topic.
4. Push the branch: `git push -u origin <branch>` if it has no upstream, otherwise `git push`. Do not force-push.

These steps are the user's request to push, so do not stop before running the push.
