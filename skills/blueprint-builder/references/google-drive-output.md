# Google Drive output

Where every file of a run goes, and how it looks. Read this before you create your first file.
Source of truth: `shared/google-drive-output.md` in the repo; `build-zips.sh` copies it into every skill.

## Where files go

- research-director makes one folder at the start of a run, `Review Research - {Brand} - {YYYY-MM-DD}`,
  in the Drive folder the operator names (My Drive when they name none), and passes its folder ID to
  every skill. Every file of the run goes in that folder, nowhere else.
- Title each file `{Document} - {Brand}`, for example `Review Analysis - Acme`, so a run sorts together.
- What the skills call a **Sheet** (rows: analyses, ads, sources, gap matrix, angle bank, script
  element bank) is a Google Sheet. What they call a **Doc** (prose: brief, VOC dictionary, audience
  segments, organic intelligence) is a Google Doc.
- customer-intelligence also writes the reviews it gathered to `Raw Reviews - {Brand}`, one Sheet per
  brand, columns `text, rating, date, source, url`. Every quote in the analysis can then be checked
  against its original. Leave reviewer names out.

## Make a Doc

1. Write the whole document as markdown: `#` title, `##` sections, `**bold**`, lists, tables.
2. Create it with Drive's create-file tool (`create_file` in Claude's Google Drive connector): `title`,
   `parentId` = the run's folder ID, `contentMimeType: text/markdown`, `textContent` = the markdown.
   Drive converts it into a Doc with real headings, bold, bullets and tables.

Done when: the file opens as a Google Doc with heading styles and no literal `#` or `**` in the text.

## Make a Sheet

1. Write the rows as CSV, header row first. Put any cell that holds a comma, a quote or a line break
   in double quotes, and double the quotes inside it (`"Review #7: ""late again"""`).
2. Create it with `create_file`: `contentMimeType: text/csv`, `textContent` = the CSV. Drive converts
   it into a Sheet with one tab.
3. Read the tab's `sheetId` (`get_spreadsheet`, fields `sheets.properties`).
4. Format it in one `update_spreadsheet` batch, the house style:
   - rename the tab to the document name, freeze row 1
   - header row: background `#0A0A0A` (0.04, 0.04, 0.04), white bold text
   - body rows: wrap text, align top
   - auto-resize the columns, then set columns holding quotes or descriptions to 360 px
   - a basic filter over the data range
   - write field masks as full paths, comma-separated (`userEnteredFormat.textFormat,userEnteredFormat.wrapStrategy`);
     the connector refuses the bracket form `userEnteredFormat(...)`
5. Add the document's extras from the table below in the same batch.
6. More rows later: append them (`append_values`) instead of making the file again.

Done when: `get_spreadsheet` shows the tab title and `frozenRowCount: 1`, and the header row is dark.

| Sheet | Extras |
|---|---|
| Angle Bank | Conditional rules on the Status column (CUSTOM_FORMULA, e.g. `=$F2="Killed"`): `Priority: HIGH` row light green (0.85, 0.95, 0.82); `Killed` row light red (0.98, 0.86, 0.86) with strikethrough. Allocation column text: Proven blue, Strategic orange, Wildcard purple. Sort Priority: HIGH first, then by rank. |
| Review Analysis | `Source` (Brand or competitor name) as the first column, so the filter splits brands. |
| Competitive Gap Matrix | Sort by opportunity size, largest first. |
| Script Element Bank | Colour the section label cells: Product light purple, Persona light blue, Marketing light orange. |
| Raw Reviews | No wrap on `text`; width 480 px. |

## When Drive is not connected

If the Google Drive or Google Sheets connector is missing or refuses a write, say so once in the chat,
write the same documents as markdown files instead (Claude Code: `review-research/{brand-slug}/`; the
Claude app: files the operator can download), and carry on. Name the fallback in the final summary.

## Finish

research-director's final summary and the brief's last section list every file with its Drive link.
