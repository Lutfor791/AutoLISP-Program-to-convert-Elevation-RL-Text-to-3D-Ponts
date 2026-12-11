# AutoCAD verification checklist — TextTo3DPoints

The revised routine has been reviewed statically from the author's source. The author supplied a demonstration DWG; independent AutoCAD execution and geometry inspection have not been performed. Use a fresh copy for each test.

## Mixed TEXT/MTEXT coordinate fixture

In a blank drawing, use World UCS and decimal units. Create these plain text labels with known insertion coordinates, using left-justified TEXT for the baseline. All except G are in Model space.

| ID | Entity | Label | Insertion X | Insertion Y | Insertion Z | Expected point |
| --- | --- | --- | ---: | ---: | ---: | --- |
| A | TEXT | 12.75 | 100 | 200 | 0 | (100, 200, 12.75) |
| B | MTEXT | 0 | 110 | 200 | 5 | (110, 200, 0) |
| C | TEXT | -3.50 | 120 | 200 | 0 | (120, 200, -3.50) |
| D | MTEXT | 25.10 | 130 | 200 | 0 | (130, 200, 25.10) |
| E | TEXT | ABC | 140 | 200 | 0 | None |
| F | MTEXT | ABC | 150 | 200 | 0 | None |
| G | TEXT (separate layout) | 99.00 | 160 | 200 | 0 | None in Model run |

Also add a LINE near the labels to verify that non-text objects are excluded.

## Tests

1. Load `Create3DPointsFromTexts.lsp` via APPLOAD and enter `TextTo3DPoints`.
2. **All mode:** enter A in Model space. Expect four new points (A–D), with the count 4. Inspect XYZ in WCS using Properties or LIST; verify the original labels remain unchanged and G is excluded.
3. **Manual selection:** on a fresh copy, press Enter at the mode prompt and individually select A and B; press Enter again. Expect two points and count 2.
4. **Polygon selection:** on a fresh copy, choose default Select, use WP or CP to select a region containing C and D but no other numeric labels; press Enter. Expect two new points and count 2. Non-text objects should not be processed.
5. **Invalid and empty selection:** select E and F alone; expect zero created points. On a fresh empty tab, test All mode and verify the no-objects message.
6. **Whitespace:** test separate TEXT and MTEXT labels with leading/trailing spaces; check that plain numeric content is parsed.
7. **Alignment:** separately test centered, right-justified, rotated TEXT and different MTEXT attachment settings. Compare the actual ActiveX InsertionPoint with the intended survey location; do not assume they coincide.
8. **Repeat run:** on a copy, run twice and record duplicate point behavior. Deduplication is not implemented.
9. Test unsupported formats (e.g., RL prefixes, formatted MTEXT, decimal commas, unit suffixes) and record actual parsing behavior. No promise is made that these formats are supported.

Suggested numeric tolerance for the synthetic fixture: 0.000001 drawing units. The expected count is successful POINT creation, not the number of selected labels; skipped items are not reported separately.

## Author's demonstration DWG

The author describes `RL_Texts_MTexts.dwg` as a left-side set of red TEXT and white MTEXT annotations and a right-side result with both text types plus purple 3D points. The DWG is not yet uploaded to the repository. Point color is not assigned by this routine. Test on a copy and select only the intended source group, since the All option may include both groups.

## Test result record

| Field | Actual result |
| --- | --- |
| Date, tester and AutoCAD version | Not recorded |
| Tested commit or branch | Not recorded |
| All-mode count and XYZ | Not independently tested |
| Individual selection | Not independently tested |
| Polygon selection | Not independently tested |
| Invalid/empty selection | Not independently tested |
| Whitespace and justified labels | Not independently tested |
| Repeat-run behavior | Not independently tested |
| Overall result and discrepancies | Not independently tested |

Report actual results with minimal non-confidential examples, command output, and expected versus actual behavior.

The earlier MTEXT-only checklist is retained in Git history. To test the legacy command, use MTEXT labels only and load `Create3DPointsFromMovedMText.lsp`; it has no manual selection mode or successful point count.
