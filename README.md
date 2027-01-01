<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="Square notes on a stave, one per sentence. A fifth note falls off the end, flagged by Fermata.">
</p>

# Vale Plainsong

These [Vale](https://vale.sh) rules hold Markdown to a tapered shape: a short pitch under each heading, then paragraphs sized for clarity.

A reader skims the first paragraph under each heading and decides whether to read on. Tapered writing puts the point of a section in that paragraph, as short and plain as it can be while it still makes the point. The paragraphs after it run to four sentences or fewer, and paragraphs and sentences in a row vary in shape.

The style suits documents with two audiences, such as instructions an agent reads in full and a maintainer skims.

## See it work

Vale flags a section that opens on a list, and a long paragraph whose sentences are all built the same way.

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
 1:1   warning  This section opens without a lead. Open it with a one-sentence pitch.                             Plainsong.Tacet
 10:1  warning  This paragraph has 5 sentences. Keep it to four or fewer.                                         Plainsong.Fermata
 10:1  warning  5 sentences in a row split into the same number of parts at commas and dashes. Vary one of them.  Plainsong.StrophicWarning

✖ 0 errors, 3 warnings and 0 suggestions in 1 file.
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
| `Cadence` | suggestion | A run of three paragraphs of about the same height, wrapped at 120 characters |
| `CadenceWarning` | warning | Four in a row |
| `CadenceError` | error | Five or more in a row |
| `Fermata` | warning | A paragraph of more than four sentences |
| `Incipit` | suggestion | A lead of two sentences, which may tighten to one |
| `IncipitWarning` | warning | A lead of more than two sentences |
| `Medley` | suggestion | The fifth block under one heading |
| `Melisma` | suggestion | A sentence of 20 to 30 words that adds two or more ideas after commas, with words such as "which", "so", and "and" |
| `Monotone` | suggestion | A run of four sentences in one paragraph, where the longest has at most a quarter more words than the shortest |
| `MonotoneWarning` | warning | Five or more in a row |
| `Ostinato` | suggestion | A run of four prepositional phrases |
| `OstinatoWarning` | warning | Five or more in a row |
| `Strophic` | suggestion | A run of four sentences in one paragraph that split into the same number of parts at commas, colons, semicolons, and dashes |
| `StrophicWarning` | warning | Five or more in a row |
| `Tacet` | warning | A section that opens on a list, a table, a quote, a code block, an image on its own, or a subheading |
| `Waver` | suggestion | A sentence with two hedges, such as "could" and "possibly" |
| `WaverWarning` | warning | A sentence with three or more hedges |

A Vale rule has one level, so a higher level is a separate rule, such as `IncipitWarning`. To switch a check off, switch off each of its rules.

A lead is the paragraph straight after a heading. Paragraphs, lists, tables, quotes, and code blocks each count as one block, starting with the lead, and the count starts again at every heading. A one-line paragraph ends a `Cadence` run.

## Limits

Know these limits before you trust a clean run.

- **Lists that dodge a limit.** A long paragraph broken into list items passes the paragraph limit, and the list counts as one block. Keep a list for items that are a list.
- **Long sentences.** No rule here limits the length of a sentence, and `Melisma` stops at 30 words. Pair the style with a sentence length rule, such as `Microsoft.SentenceLength`.
- **Other Markdown syntax.** `Medley` knows `#` headings, lists that start with `-` or a number, tables, quotes, code fenced with backticks, and YAML front matter. Anything else, such as a `*` list or a `~~~` fence, reads as a paragraph. `Tacet` misses a heading underlined with `===` or `---`, and takes a linked image or a row of images for a lead.
- **Abbreviations.** One before a capital letter or a number, such as "Fig. 3", can count as the end of a sentence.

## Test

Run the style's test cases and the package test from the repository root.

```sh
vale test src/Plainsong
bash tests/package.sh
```

The package test needs Python 3. It builds `Plainsong.zip`, installs it with `vale sync`, and checks what Vale reports on two short files.

The `Unit tests` check runs the same commands with a pinned Vale 3 release on each pull request that changes more than Markdown. A version tag runs them again, and the release publishes the zip only if they pass.

## Layout

Each top-level folder has one job.

- `src/` holds the `Plainsong` style. The `.tengo` files hold the code its rules share. The test cases are in the same folder, so they ship in the package.
- `tests/` holds the script that builds and tests the package.
- `assets/` holds the README art.
- `.github/` holds the test, code quality, prose quality, issue prose, leak guard, release, and Dependabot merge workflows, the action that installs Vale, and the versions of the shared checks.

## Contribute

Before your first commit, switch on the [leak guard](https://github.com/HaydenReeve/.github/blob/main/.githooks/README.md#setup), which blocks commits and pushes that contain personal or machine-specific data. The shared checks in [`HaydenReeve/.github`](https://github.com/HaydenReeve/.github) read every pull request, and a leak, a failing unit test, a new linter finding, or new text that breaks the prose rules blocks the merge.

## Licence

This repository uses the GNU Affero General Public License, version 3 only (`AGPL-3.0-only`). See [LICENSE](LICENSE).
