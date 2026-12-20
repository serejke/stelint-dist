---
name: commit
description: Write the commit message of the staged files, and correct it with `stelint commit` until it passes. Use when the user asks to commit, to write a commit message, or to check a commit message with stelint, in a project whose .stelint/config.toml has the table [commit].
argument-hint: "[the change in a few words]"
---

# Write a commit message that stelint checks

Do these steps in the project root. The arguments of this skill can tell
the change in some words.

## Before the message

1. Run `git diff --cached --stat`. If the commit has no staged file, tell
   the person and stop. Do not add a file to the git index without the
   approval of the person.
2. If `.stelint/config.toml` has no table `[commit]`, stelint does not
   check the commit messages. Tell the person about `/stelint:init`, and
   stop.
3. Read the writing guides of the commit messages:
   `.claude/rules/stelint-commits.md`, `.claude/rules/stelint-prose.md`
   and `.claude/rules/stelint-project.md`. Also read each other rule of
   the project for commit messages, for example
   `.claude/rules/git-commits.md`.
4. Run `stelint dictionary resolve` with the files that
   `git diff --cached --name-only` gives. Read each dictionary that it
   prints. The commit message can use only the terms of these
   dictionaries.
5. Read the change: `git diff --cached`.

## The message

6. Write the commit message to a file in a temporary folder, not in the
   project.
7. Run `stelint commit <file>`. Correct each diagnostic with the level
   `error`. The help text of each diagnostic tells how to correct it. Run
   the command again until its exit code is 0.
8. Do not add a term to a dictionary only for the commit message. If the
   change adds a term, the change adds it to a dictionary too.
9. If the exit code is 2, read the message on the standard error and tell
   the person. Do not change `.stelint/config.toml` without approval.

## The commit

10. Run `git commit -F <file>`. If the git hook of stelint fails, correct
    the message with step 7 and run the command again.
11. Do not use `git commit --no-verify`.
12. Tell the person the commit title and the commit hash.
