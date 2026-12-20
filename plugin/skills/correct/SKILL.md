---
name: correct
description: Correct the stelint diagnostics of a project with sonnet subagents that use only the terms of the stelint dictionaries and keep every fact. Use after /stelint:dictionary, or when the user asks to fix, correct or clean up the stelint diagnostics of a project or a folder.
argument-hint: "[paths]"
---

# Correct the prose of a project

Agents correct the diagnostics of stelint with the terms of the
dictionaries. They do not add a term. Without arguments, correct all the
project.

1. Run `stelint dictionary check`. If it fails, correct the dictionaries
   first.
2. Run `stelint --format json <paths>`.
3. Run `stelint dictionary resolve` one time, with all the files that have
   diagnostics. Put the files with the same dictionaries in one group.
4. Divide each group into batches of approximately 10 files or 150
   diagnostics. Give each batch to an agent on `sonnet`, not `haiku`,
   because a change of the meaning is the risk. Give the agent this text,
   with the parts in `<>` filled in:

   ```text
   Correct the stelint diagnostics of these files in <project root>.

   Diagnostics, one JSON object for each line:
   <the lines of `stelint --format json` for these files>

   Before the first change, read with the Read tool: these dictionaries
   <dictionary paths>, and each writing guide .claude/rules/stelint-*.md
   that applies to these files.

   - Keep each fact and the meaning of each sentence. Read the code that
     each sentence tells about.
   - Change only comments and documents, not code and not .stelint/.
   - Use a term only where its dictionary applies:
     `stelint dictionary find <term> --path <file>` exits 1 if it does not.
   - If a sentence is false or in the wrong section, do not correct it.
   - If a sentence needs a term that no dictionary of its file gives, do not
     make one: write a term request with the word, the file and line, the
     sentence, a meaning and the cause.

   At the end, `stelint <files>` must give 0 errors, except in the
   sentences that you report. Report each term request, each fact that you
   removed or made general, and each false or misplaced sentence.
   ```

5. Show each reported sentence to the person, and get a decision. Give the
   term requests to `/stelint:dictionary`. Then give the files with other
   diagnostics to agents again.
6. Read the diff of each part of the text that an agent reports, and of
   one file of each agent. Compare the text with its code. If a change
   removed a fact or changed it, correct the text.
7. Run `stelint <paths>` and tell the person the number of diagnostics of
   each level. Do not write a baseline or make a commit without the
   approval of the person.
