<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="A four-line stave for each paragraph, with one square note per sentence. A fifth note falls off the last stave, flagged by ParagraphLength.">
</p>

# Vale Plainsong

These [Vale](https://vale.sh) rules hold Markdown to a tapered shape: a short pitch under each heading, then paragraphs sized for clarity.

A reader skims the first paragraph under each heading and decides whether to read on. Tapered writing puts the point of a section in that paragraph, as short and plain as it can be while it still makes the point. The paragraphs after it run to four sentences or fewer, and no three in a row share a sentence count.

The style suits documents with two audiences, such as instructions an agent reads in full and a maintainer skims.

## See it work

Vale flags a section that opens on a list and a paragraph that runs long.

```md
# Setup

- Install Vale.
- Copy the style.

## Configure

Vale reads its settings from `.vale.ini` in the project root.

The file names the folder that holds your styles. It also lists the styles each file type uses. You can set a minimum alert level there too. Most projects keep it short. Ours runs to six lines.
```

```text
$ vale setup.md
 3:1   suggestion  This section opens without a lead. Open it with a one-sentence pitch.  Plainsong.LeadMissing
 10:1  warning     This paragraph has 5.00 sentences. Keep it to four or fewer.           Plainsong.ParagraphLength
```

## Install

Copy `styles/Plainsong/` into the folder your `StylesPath` names, then switch the style on.

```ini
StylesPath = styles

[*.md]
BasedOnStyles = Plainsong
```

Change one rule's level, or switch it off, by naming it under `[*.md]`.

```ini
Plainsong.LeadWords = NO
Plainsong.ParagraphLength = error
```

## The rules

The `Plainsong` style holds seven rules.

| Rule | Level | Flags |
| --- | --- | --- |
| `LeadMissing` | suggestion | A section that opens on a list, a table, a quote, or a code block |
| `LeadLong` | warning | A lead of more than two sentences |
| `LeadTwo` | suggestion | A lead of two sentences, which may tighten to one |
| `LeadWords` | suggestion | A lead of more than 30 words |
| `ParagraphLength` | warning | A paragraph of more than four sentences |
| `SectionBlocks` | suggestion | The fifth block under one heading |
| `Variation` | suggestion | The third paragraph in a row with the same sentence count |

A lead is the paragraph straight after a heading. Paragraphs, lists, tables, quotes, and code blocks each count as one block, starting with the lead, and the count starts again at every heading.

## Limits

Know three limits before you trust a clean run.

- **Lists that dodge a limit.** A long paragraph broken into list items passes the paragraph limit, and the list counts as one block. Keep a list for items that are a list.
- **Other Markdown syntax.** `LeadMissing`, `SectionBlocks`, and `Variation` read the raw file. They know `#` headings, lists that start with `-` or a number, tables, quotes, code fenced with backticks, and YAML front matter. Anything else, such as a `*` list or a `~~~` fence, reads as a paragraph.
- **Sentence counts.** `Variation` counts a sentence at each full stop, question mark, or exclamation mark followed by a space or a line end, so an abbreviation such as "e.g." adds one. `LeadLong`, `LeadTwo`, and `ParagraphLength` use Vale's own sentence count, so the two can differ.

## Test

Run the style's test cases from the repository root.

```sh
vale test styles/Plainsong
```

The cases live in `styles/Plainsong/Plainsong.test.yml`. CI runs the same command with Vale 3.28.1 on every push and pull request, and lints this repository's Markdown with the same rules, failing on any warning.

## Contribute

Before your first commit, follow `.githooks/README.md` to set up the leak guard, which blocks commits and pushes that contain personal or machine-specific data.

## Licence

These rules use the [MIT licence](LICENSE), as Vale does.
