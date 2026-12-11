# AutoCAD Verification Checklist

The original `MTextTo3DPoints` command has been reviewed from its source, but not executed in AutoCAD as part of these documentation changes. Test on a **copy** of a drawing before using it in a project.

## Prepare a controlled drawing

Create MTEXT objects on the current tab with these representative values, at known insertion points:

| MTEXT | Expected behavior |
| --- | --- |
| `12.75` | Create a 3D point with Z = 12.75 |
| `0` | Create a 3D point with Z = 0 |
| `-3.50` | Create a 3D point with Z = -3.50 |
| `ABC` | Skip; not a numerical elevation |
| `RL 12.75` | Treat as unsupported unless preprocessing is implemented |
| Empty or formatted/multiline MTEXT | Review parsing behavior; do not assume it is supported |

For each numeric label, record its intended insertion X/Y and the resulting point X/Y/Z.

## Test procedure

1. Save a copy of the DWG and note its units and elevation datum.
2. Load `Create3DPointsFromMovedMText.lsp` via `APPLOAD`.
3. Run `MTextTo3DPoints` on the tab containing the controlled labels.
4. Count newly created POINT entities and inspect their coordinates with `LIST` or the Properties palette.
5. Confirm each point's X/Y matches the corresponding MTEXT insertion coordinates and its Z matches the parsed value.
6. Confirm non-numeric labels do not create points.
7. Confirm the original MTEXT was not altered.
8. Check another drawing tab to confirm the command scans only the active tab.
9. Restore the backup or undo before re-running: the routine does not deduplicate points.
10. Record the AutoCAD version, input examples, actual point counts, discrepancies, and screenshots.

## Production-quality considerations

- A future version should offer selection-set processing rather than blindly processing all MTEXT.
- It should report created/skipped counts and check the return value of `entmake`.
- It should consider text formatting and decimal separators explicitly.
- Input annotations must be spatially located at the intended elevation points.
- Test any enhanced version separately before replacing the original script.

## Reproducible coordinate fixture

Use a new blank drawing in World UCS with decimal drawing units. These are synthetic coordinates, not survey observations. Create four separate plain MTEXT entities in Model space using the exact insertion points below (set the insertion point using Properties if necessary). Do not include any other MTEXT in this tab for the baseline run. Add the fifth label in a separate layout.

| ID | Tab | MTEXT | Insertion X | Insertion Y | Insertion Z | Expected new POINT (WCS) |
| --- | --- | --- | ---: | ---: | ---: | --- |
| A | Model | 12.75 | 100 | 200 | 0 | (100, 200, 12.75) |
| B | Model | 0 | 110 | 200 | 5 | (110, 200, 0) |
| C | Model | -3.50 | 120 | 200 | 0 | (120, 200, -3.50) |
| D | Model | ABC | 130 | 200 | 0 | None |
| E | Separate layout | 99.00 | 140 | 200 | 0 | None during Model-space run |

Baseline acceptance criteria:

- Exactly three new POINT entities in Model space, at the listed coordinates; all four original MTEXT entities remain unchanged.
- No new POINT in the separate layout.
- Case B confirms that the output Z comes from the label rather than the original insertion Z.
- Compare coordinates numerically in WCS (suggested tolerance: 0.000001 drawing units for this synthetic fixture).
- On an independent copy, execute the command on a tab without MTEXT and confirm that no points are added.
- On another independent copy, repeat the baseline command and record the duplicate-point behavior. Do not mistake this for a deduplication test that is expected to pass.

### Enhanced version verification

For a candidate version that adds reporting, check that the baseline reports three created and one skipped, with the off-tab label excluded. Also check whitespace handling using a separate copy with plain numeric text surrounded by spaces. Record actual behavior rather than assuming formatted MTEXT, decimal commas or unit suffixes are accepted. If an entity creation failure can be safely reproduced, verify that it is not counted as successfully created.

Test the baseline and candidate separately using fresh copies of the same fixture. Do not replace the published routine until the candidate passes the intended checks.

## Test result record

Copy the following into your local test notes or a GitHub issue, omitting sensitive drawing content.

| Field | Actual result |
| --- | --- |
| Test date and tester | Not recorded |
| AutoCAD version / operating system | Not recorded |
| Tested commit SHA or branch | Not recorded |
| Model-space point count before / after | Not recorded |
| Coordinates A, B, C verified | Not recorded |
| Invalid label D skipped | Not recorded |
| Off-tab label E untouched | Not recorded |
| Empty-tab behavior | Not recorded |
| Repeat-run behavior | Not recorded |
| Candidate created/skipped reporting (if applicable) | Not recorded |
| Overall result and discrepancies | Not tested |

When reporting a problem, include the command output, a minimal synthetic example, expected versus actual behavior, and reproduction steps. Do not upload client drawings or confidential project data.

**Status:** The fixture and expected outcomes above are a proposed reproducible test procedure, not completed AutoCAD runtime tests or evidence of external adoption.
