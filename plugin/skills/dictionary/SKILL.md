---
name: dictionary
description: Design the layered stelint dictionaries of a project - a project dictionary for the shared terms and a dictionary with paths for each module that has its own words. Uses `stelint dictionary usage` and `unknown` per module, places each term at the smallest scope with the rules of stelint-prose.md, shows the plan, then writes and validates .stelint/dictionaries/. Use after /stelint:init, before /stelint:correct, for a new module, for term requests, or when the user asks to design, split or revise the stelint dictionaries.
argument-hint: "[paths of the modules to revise]"
---

# Make the dictionaries of a project

This skill selects the terms of a project and puts each term in the correct
dictionary. `.claude/rules/stelint-prose.md`, section "Words", gives the
rules. Read it first.

Make the decisions with the person, and do not give them to an agent. Only
step 4 can go to other agents. Without arguments, do all the project. With
paths or with term requests, do only these modules or words.

## Data

1. Run `stelint dictionary check`. Correct each problem first.
2. Write one line for each module: its path, its function, and the source
   of its words. A source is for example a protocol or an external API. A
   package of the checked files is a module. The documents of the project
   root are one module.
3. Run `stelint dictionary usage --format json` and `stelint dictionary
   unknown --limit 0`. The files of each term give the modules that use it.
   A term with the number 0 is not used. Each file out of the paths of a
   dictionary, and each word with `term of`, shows a term out of its scope.
4. A module can have unknown words. Read two sentences for each word that
   can be a term, and write its object. A type name can give a term: `LbPair`
   gives "lb pair". With more than 5 such modules, give this step to one
   agent for each module.

## Decisions

5. Put each word in a dictionary with the rules of item 7 of
   `stelint-prose.md`. `stelint dictionary check --approved-terms` and the
   numbers of step 3 give the terms that its last rule can remove.
6. Show the changes to the person and get approval. Give each dictionary
   with its paths, the terms that move, and each word with two objects.

## Files

7. Write each dictionary in `.stelint/dictionaries/`. Write each meaning in
   one or two sentences of STE: a term of a larger scope, then the
   difference. A dictionary with paths starts with this format:

   ```markdown
   ---
   paths:
     - "crates/venue/**"
   ---

   # Venue

   These terms apply only to the files of `crates/venue/**`.

   | Term | Meaning |
   |---|---|
   | pair | The pool of a venue. |
   ```

8. Run `stelint dictionary check`, `stelint dictionary unknown --limit 0` and
   `stelint`. Correct the dictionaries until the three commands pass.
9. Tell the person the number of terms of each dictionary. Then tell the
   person to run `/stelint:correct`.
