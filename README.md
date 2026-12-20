# stelint

stelint is a linter for the prose of a code project. It checks comments and
Markdown documents against ASD-STE100 Simplified Technical English and
against the dictionary of the project.

The source code of stelint is private. This repository holds its releases
and its plugin for Claude Code.

## Install

```bash
curl -fsSL https://github.com/serejke/stelint-dist/releases/latest/download/install.sh | sh
stelint model update   # install Stanza, 1 GB, one time
stelint init
stelint
```

`install.sh` installs the binary for Linux or macOS in `~/.local/bin`.
`STELINT_VERSION` gives a different version, and `STELINT_INSTALL_DIR` a
different folder.

stelint does not supply the ASD-STE100 word list. Without it, stelint does
not check the words. The skill `/stelint:word-list` makes it from the PDF of
the specification.

## The plugin for Claude Code

```text
/plugin marketplace add serejke/stelint-dist
/plugin install stelint@stelint
/stelint:init
```
