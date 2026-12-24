---
name: init
description: Start stelint in the current project. Installs the stelint binary and Stanza if they are missing, tells how to get the ASD-STE100 word list, runs `stelint init`, and writes stelint-project.md for this project. Use when the user wants to start using stelint, wants STE writing rules for code comments and Markdown, or asks to init or set up stelint.
argument-hint: "[--check-guide]"
---

# Start stelint in a project

Do these steps in the project root. After each step, tell the person the
result in one or two sentences. Before you install a program or change a
file of the project, get the approval of the person.

## The binary

1. Run `stelint --version`. If it gives a version, go to "Stanza".
2. If the command is not available, get the approval of the person for
   this command. It runs `install.sh` of the last release of stelint:

   ```bash
   curl -fsSL https://github.com/serejke/stelint-dist/releases/latest/download/install.sh | sh
   ```

   The script puts the binary in `~/.local/bin`. It gives a message if that
   folder is not in `PATH`.
3. If `curl` is not available, replace `curl -fsSL` with `wget -qO-` in
   the command.
4. If the person does not give approval, stop. stelint cannot operate
   without the binary.

## Stanza

stelint gives each word its part of speech with Stanza, a part-of-speech
model. `stelint model update` installs Stanza in
`~/.stelint/stanza/` with `uv`. The first installation downloads
approximately 1 GB.

The prose of a project can be in English or in Russian. Read some comments
and documents of the project to find its language. For Russian prose, add
`--language ru` to `stelint model update` and to `stelint init`.

5. If the file `~/.stelint/stanza/versions.json` is on the computer, go to
   "The ASD-STE100 word list". For Russian prose, that file is
   `versions-ru.json`.
6. If `uv --version` fails, tell the person to install `uv` from
   <https://docs.astral.sh/uv/>.
7. Get the approval of the person, then run `stelint model update`. A check
   of stelint stops without Stanza. The other steps of this skill do not
   use Stanza.

## The ASD-STE100 word list

The word list of ASD-STE100 gives the approved words of STE. The rule
`vocabulary` of stelint reads it. For Russian prose, go to "The project
files": stelint supplies the approved words of Russian.

8. If the file `~/.stelint/words/asd-ste100-issue9.toml` is on the computer,
   go to "The project files".
9. Tell the person these facts:
   - ASD has the copyright of ASD-STE100. Thus stelint does not supply its
     word list.
   - ASD gives the PDF of the specification free. Write your data at
     <https://www.asd-ste100.org/>, and then download the PDF.
   - Then run `/stelint:word-list <path of the PDF>`. That skill writes
     the word list to `~/.stelint/words/asd-ste100-issue9.toml`.
   - Without the word list, `stelint init` turns off the rule `vocabulary`.
     The other rules operate.
10. Do not wait for the word list. Go to the next step.

## The project files

`stelint init` writes these files. It does not change a file of the
project.

| File | Contents | Changes |
|---|---|---|
| `.stelint/config.toml` | The files of the check, the word lists and the rules. | The project changes it. |
| `.claude/rules/stelint-prose.md` | The rules for the prose of each project. | `stelint update` writes it again. Do not change it. |
| `.claude/rules/stelint-names.md` | The rules for the names of the code, with the words of the dictionaries. | `stelint update` writes it again. Do not change it. If the project does not want these rules, remove the file. |
| `.claude/rules/stelint-project.md` | The rules of this project. | The project changes it. |
| `.claude/rules/stelint-check.md` | When to run stelint, and how to correct its diagnostics. It is optional. | `stelint update` writes it again. Do not change it. |
| `.claude/rules/stelint-rust.md` | The rules for the comments of the Rust files. stelint writes a writing guide for each language of the project that has one. | `stelint update` writes it again. Do not change it. |
| `.stelint/dictionaries/project.md` | The project dictionary: the terms of each file. stelint writes it only if the project has no dictionaries. | The project changes it. |
| `.claude/rules/stelint-dictionaries` | A link to `.stelint/dictionaries/`. With it, Claude Code reads each dictionary as a rule. | Commit it. Do not change it. |

11. If the arguments of this skill give `--check-guide`, use it. If not,
    tell the person about `stelint-check.md`, and get a decision. That file
    tells the agent to run stelint before each commit that changes prose.
12. Run `stelint init`, or `stelint init --check-guide`.
13. If the output gives "no change to .stelint/config.toml", the project had a
    configuration. Read it. Do not change it without the approval of the
    person.
14. If the output tells that `.stelint/config.toml` checks a writing guide of
    stelint, get approval and add its path to `[files] exclude`. The
    project cannot change that file.

## The rules of the project

`stelint-project.md` holds only the rules that make this project different
from `stelint-prose.md`. Do not write a copy of a rule of `stelint-prose.md`.

15. Read the project before you write the file:
    - `README.md`, the languages of the code and the function of the project
    - the project dictionary, if the project has one
    - the rules for comments and documents, for example
      `.claude/rules/*.md`, `CLAUDE.md` or `CONTRIBUTING.md`
    - the module docs of each package, for example the crate roots of a
      Rust project.
16. Write these items in `stelint-project.md`, if the project has them:
    - the reader: the languages of the code and the technical field that the
      reader knows
    - the words of the technical field of the project, in a word list of
      `.stelint/words/`. The terms of the project go in the dictionaries of
      `.stelint/dictionaries/`. The skill `/stelint:dictionary` selects
      them. This skill does not.
    - the sections of a module doc. Also write an override in
      `.stelint/config.toml` (see "An override for the module docs").
    - the baseline file, if the project has one
    - the commit messages, if they obey `stelint-prose.md` too
    - the names: the standard names of the technical field, and more general
      nouns that a type name cannot be.
17. Remove the HTML comment of the first text.
18. If a different file of the project gives rules for comments, tell the
    person which rules `stelint-prose.md` gives. Get approval before you
    remove that file. Change each reference to it into a reference to
    `stelint-prose.md` or `stelint-project.md`. Give a section by its
    heading, not by its number.

## The first check

19. If Stanza and the word list are on the computer, run `stelint`. Tell the
    person the number of diagnostics of each level.
20. If the project has many diagnostics, tell the person about a baseline.
    `stelint --write-baseline stelint-baseline.json` writes it. Then
    `stelint --baseline stelint-baseline.json` fails only on new
    diagnostics. If the person gives approval, write the baseline, and give
    its path in `stelint-project.md`.
21. Do not correct the prose of the project in this skill. The correction
    of a large project is a different task.
22. Tell the person the next steps: run `/stelint:dictionary` to make the
    dictionaries, and then `/stelint:correct` to correct the prose.

## The commit messages

stelint can also check each commit message when git makes the commit
("Commit messages" in the specification of stelint). The check is
optional.

23. Tell the person about the check of the commit messages, and get a
    decision. If the person does not want it, stop.
24. If the project had a configuration before this skill, get approval and
    add a table `[commit]` to it. Then run `stelint init --commits`. It
    writes `stelint-commits.md`, and a table `[commit]` in a configuration
    that this skill wrote.
25. Read the rules of the project for commit messages, for example
    `.claude/rules/git-commits.md`. Write the commit types of these rules in
    the option `types` of `commit-title`.
26. If these rules give the sections of the message body, write them in
    `required-sections` of the table `[commit]`, with `depth = 2`.
27. Get the approval of the person, then run `stelint git-hook install`.
    It writes `.git/hooks/commit-msg` and sets the git option
    `core.commentChar` of this copy of the repository.

## An override for the module docs

This override makes the first module doc of a file give the sections
`Contract` and `Not here`, in this sequence. The example is for the crate
roots of a Rust project. For a different language, give the files of its
modules.

```toml
[[overrides]]
files = ["crates/*/src/lib.rs", "crates/*/src/main.rs"]
rules.required-sections = { level = "error", sections = ["Contract", "Not here"] }
rules.section-order = { level = "error", sections = ["Contract", "Not here"], strict = true }
```
