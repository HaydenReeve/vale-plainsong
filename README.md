# vale-plainsong

[Vale](https://vale.sh) rules that hold Markdown to a tapered shape: a short pitch under each heading, then paragraphs sized for clarity.

A reader skims the first line under each heading and decides whether to read on. Tapered writing puts the point of a section in that line, as short and plain as it can be while it still makes the point. The paragraphs after it run to four sentences or fewer, and no three in a row share a sentence count.

The style is made for documents with two audiences, such as instructions an agent reads in full and a maintainer skims.

## The rules

The `Plainsong` style holds seven rules, each a warning or a suggestion.

| Rule | Level | Flags |
| --- | --- | --- |
| `LeadMissing` | suggestion | A section that opens on a list, a table, a quote, or a code block |
| `LeadLong` | warning | A lead of more than two sentences |
| `LeadTwo` | suggestion | A lead of two sentences, which may tighten to one |
| `LeadWords` | suggestion | A lead of more than 30 words |
| `ParagraphLength` | warning | A paragraph of more than four sentences |
| `SectionBlocks` | suggestion | The fifth block under one heading |
| `Variation` | suggestion | The third paragraph in a row with the same sentence count |

A lead is the paragraph straight after a heading. A block is a paragraph, a list, a table, a quote, or a code block, and the count starts again at every heading.

## Install

Copy `styles/Plainsong/` into the folder your `StylesPath` names, then switch the style on.

```ini
StylesPath = styles

[*.md]
BasedOnStyles = Plainsong
```

Change one rule's level, or switch it off, by naming it in the same section.

```ini
Plainsong.LeadWords = NO
Plainsong.ParagraphLength = error
```

## What the rules miss

Know three limits before you trust a clean run.

- **Lists that dodge a limit.** A long paragraph broken into list items counts as one list, so it passes the paragraph limit. Keep a list for items that are a list.
- **Other Markdown syntax.** `LeadMissing`, `SectionBlocks`, and `Variation` read the raw file. They know `#` headings, lists that start with `-` or a number, tables, quotes, code fenced with backticks, and YAML front matter.
- **Sentence counts.** `Variation` counts a sentence at each full stop, question mark, or exclamation mark that ends a word, so an abbreviation such as "e.g." adds one. `LeadLong`, `LeadTwo`, and `ParagraphLength` use Vale's own sentence count, so the two can differ.

## Test

Run the style's test cases from the repository root.

```sh
vale test styles/Plainsong
```

The cases live in `styles/Plainsong/Plainsong.test.yml`, and the same command runs on every push. The rules are tested with Vale 3.28.1.

## Contribute

Before your first commit, set up the hooks in `.githooks/README.md`, which block commits and pushes that contain personal or machine-specific data.

## Licence

These rules use the MIT licence, the same licence as Vale. See `LICENSE`.
