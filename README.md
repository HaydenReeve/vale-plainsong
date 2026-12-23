<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="Square notes on a stave, one per sentence. A fifth note falls off the end, flagged by Fermata.">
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

The file names the folder that holds your styles. It also lists the styles each file type uses. You can set a minimum alert level there too. Most projects keep it short. Ours does too.
```

```text
$ vale setup.md

 setup.md
 1:1   warning  This section opens without a lead. Open it with a one-sentence pitch.  Plainsong.Tacet
 10:1  warning  This paragraph has 5 sentences. Keep it to four or fewer.              Plainsong.Fermata

✖ 0 errors, 2 warnings and 0 suggestions in 1 file.
```

## Install

Add the style to `.vale.ini` as a package and run `vale sync`, or copy `src/Plainsong/` into the folder your `StylesPath` names.

```ini
StylesPath = styles
Packages = https://github.com/HaydenReeve/vale-plainsong/releases/latest/download/Plainsong.zip

[*.md]
BasedOnStyles = Plainsong
```

The rules need Vale 3.32.0 or later. To change one rule's level, or switch it off, name it under `[*.md]`.

```ini
Plainsong.Medley = NO
Plainsong.Fermata = error
```

## The rules

The `Plainsong` style holds these rules.

| Rule | Level | Flags |
| --- | --- | --- |
| `Fermata` | warning | A paragraph of more than four sentences |
| `Incipit` | suggestion | A lead of two sentences, which may tighten to one |
| `IncipitWarning` | warning | A lead of more than two sentences |
| `Medley` | suggestion | The fifth block under one heading |
| `Tacet` | warning | A section that opens on a list, a table, a quote, a code block, a lone image, or a subheading |
| `Variation` | suggestion | The third paragraph in a row with the same sentence count |

A Vale rule has one level, so a higher level is a separate rule, such as `IncipitWarning`. To switch a check off, switch off each of its rules.

A lead is the paragraph straight after a heading. Paragraphs, lists, tables, quotes, and code blocks each count as one block, starting with the lead, and the count starts again at every heading.

## Limits

Know these limits before you trust a clean run.

- **Lists that dodge a limit.** A long paragraph broken into list items passes the paragraph limit, and the list counts as one block. Keep a list for items that are a list.
- **Other Markdown syntax.** `Medley` and `Variation` read the raw file. They know `#` headings, lists that start with `-` or a number, tables, quotes, code fenced with backticks, and YAML front matter. Anything else, such as a `*` list or a `~~~` fence, reads as a paragraph. `Tacet` misses a heading underlined with `===` or `---`, and takes a linked image or a row of images for a lead.
- **Abbreviations.** One before a capital letter or a number, such as "Fig. 3", can count as the end of a sentence.
- **Sentence counts.** `Variation` counts a sentence at each full stop, question mark, or exclamation mark followed by a space or a line end, so an abbreviation such as "e.g." adds one. `Fermata`, `Incipit`, and `IncipitWarning` use Vale's own sentence count, so the two can differ.

## Test

Run the style's test cases from the repository root.

```sh
vale test src/Plainsong
```

CI runs the same command with a pinned Vale 3 release on every push and pull request. It also lints this repository's Markdown with the same rules and fails on any warning.

## Layout

Each top-level folder has one job.

- `src/` holds the `Plainsong` style. The `.tengo` files hold the code its rules share. The test cases are in the same folder, so they ship in the package.
- `assets/` holds the README art.
- `.github/` holds the CI and release workflows, the action that installs Vale, and the pull request template.
- `.githooks/` holds the leak guard.

## Contribute

Before your first commit, switch on the [leak guard](.githooks/README.md#setup), which blocks commits and pushes that contain personal or machine-specific data.

## Licence

These rules use the [MIT licence](LICENSE), as Vale does.
