# The format of the word list

The word list is a TOML file. Each `[[entry]]` holds one word in one
part of speech. If a word has more than one part of speech, it has one
entry for each part of speech. The words of the examples of this file are
not words of English. They show only the format.

## The start of the file

```toml
# ASD-STE100 Simplified Technical English, Issue 9 (2025-01-15): the dictionary.
# (c) ASD. Transcribed for private use only. Do not commit, publish or distribute.
```

## The keys of an entry

| Key | Necessary | Value |
|---|---|---|
| `word` | yes | The word or the phrase, in lowercase. |
| `pos` | yes | The part of speech: `n`, `v`, `adj`, `adv`, `pron`, `art`, `prep` or `conj`. Write `phrase` or `prefix` if the dictionary gives no part of speech. |
| `approved` | yes | `true` for an approved word, `false` for a word that is not approved. |
| `forms` | no | The inflected forms that the dictionary gives for an approved word. stelint does not let a writer use a different inflected form of the word. |
| `use` | no | The approved words that replace a word that is not approved. |
| `other_meanings_use` | no | For an approved word, the words to use for the meanings that the word does not have. |
| `note` | no | A short text about the limits of the word. stelint shows it in a help text. |
| `headword` | no | The first word of the entry in the dictionary, if it is different from `word`. |
| `variants` | no | Different texts of the same word in the dictionary. |
| `only_in` | no | The one context where the dictionary lets a writer use the word. |
| `page` | no | The page of the PDF that gives the entry. |

stelint reads only `word`, `pos`, `approved`, `forms`, `use`,
`other_meanings_use` and `note`. The other keys are for a person. Each other
key is an error.

## A replacement

A replacement is an inline table. Only `word` is necessary.

| Key | Value |
|---|---|
| `word` | The approved word or phrase. |
| `tag` | Its part of speech, with the values of `pos`. Write `tn` for a technical noun and `tv` for a technical verb. |
| `note` | A short text about the replacement. |
| `raw` | `true` if the dictionary gives the replacement as a phrase with "...". |

## Examples

```toml
[[entry]]
word = "blick"
pos = "n"
approved = true
page = 12

[[entry]]
word = "glorp"
pos = "v"
approved = true
forms = ["glorps", "glorped"]
other_meanings_use = [{ word = "blick", tag = "n", note = "for the second meaning" }]
page = 13

[[entry]]
word = "snarf"
pos = "v"
approved = false
use = [{ word = "glorp", tag = "v" }, { word = "zib", tag = "tv" }]
page = 14
```
