---
name: word-list
description: Make the ASD-STE100 word list of stelint from the PDF of the ASD-STE100 specification, and write it to ~/.stelint/words/asd-ste100-issue9.toml. Use when the user has the ASD-STE100 PDF and needs the word list for stelint, or when stelint reports that there is no word list at that path.
argument-hint: "[path of the ASD-STE100 PDF]"
---

# Make the ASD-STE100 word list

This skill reads the dictionary of the ASD-STE100 specification and writes
the word list of stelint: `~/.stelint/words/asd-ste100-issue9.toml`. The
rule `vocabulary` of stelint reads it.
[`word-list-format.md`](word-list-format.md) gives the format of the file.

## The data of ASD

ASD has the copyright of ASD-STE100. Each person gets the PDF from ASD, at
<https://www.asd-ste100.org/>.

1. Write the word list only to `~/.stelint/words/asd-ste100-issue9.toml`.
2. Do not write the word list, or a part of it, in a repository.
3. Do not send the text of the PDF or the word list to a different service.
4. Start the file with the comment of the format: the issue, the date, and
   the copyright of ASD.

## Steps

5. Find the PDF. The arguments of this skill give its path. If they do
   not, get the path from the person.
6. If the file `~/.stelint/words/asd-ste100-issue9.toml` is on the computer,
   get the approval of the person before you replace it.
7. Find the dictionary in the PDF, and the first page and the last page of
   its entries. Read the text at the start of the dictionary. It tells how
   the dictionary shows an approved word and its alternatives.
8. Make a text file of the pages with `pdftotext -layout -f <first page> -l
   <last page>`, if it is available. Write the text to a temporary folder
   that is not in a repository.
9. Divide the pages into ranges of approximately 20 pages. Give each range to
   one subagent. Thus the subagents operate at the same time. Give each
   subagent these instructions:
   - the format of [`word-list-format.md`](word-list-format.md)
   - the path of the text of its pages, and the path of its TOML part in
     the temporary folder
   - one `[[entry]]` for each word and each part of speech, in the sequence
     of the dictionary
   - the `page` of the PDF for each entry.
10. Put the TOML parts into one file, in the sequence of the pages. If an
    entry occurs two times at the limit of two ranges, remove one.
11. Check the word list with stelint (see "Check the word list"). Correct each
    problem, and check again.
12. Compare 20 random entries with the PDF. Compare the first entry and the
    last entry of each letter too. Correct each difference.
13. Write the file to `~/.stelint/words/asd-ste100-issue9.toml`. Remove the
    temporary folder.
14. Tell the person the number of entries. Tell the person to change the
    `.stelint/config.toml` of each project:
    - Put `"~/.stelint/words/asd-ste100-issue9.toml"` in `[words] lists`.
    - Remove `vocabulary = "off"` from `[rules]`.

## Check the word list

stelint reads each word list of the configuration before a check. A word
list that is not correct is a configuration error, with the problem and its
line.

1. Make a temporary project with `.stelint/config.toml` and one Markdown
   file:

   ```toml
   [words]
   lists = ["/path/of/the/word/list.toml"]
   ```

2. Run `stelint --root <temporary project>`. The exit code 2 tells that the
   word list is not correct. The message gives the problem.
