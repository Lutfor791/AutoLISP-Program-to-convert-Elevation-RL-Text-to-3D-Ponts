# Verification checklist — TextTo3DPoints 2.0

## Recorded demonstration

The author's Civil 3D 2025 screen recording shows 120 points created in interactive selection mode and 120 points created in All mode after resetting the drawing. The approved 67-second video shows both command results and 3D inspection. These results are not independent runtime tests or proof of every XYZ coordinate.

The repository includes the [input DWG without generated points](../RL_Texts_MTexts_without_3DPoints.dwg), the [reference DWG with generated points](../RL_Texts_MTexts_with_3DPoints.dwg), and the [approved demonstration video](../TextTo3DPoints_Demo_Final.mp4). Use a copy of the input DWG to reproduce the demonstration and compare with the reference drawing. The drawing files' binary format was identified, but their geometry has not been independently inspected.

## Reproducible fixture

Use a new drawing in World UCS with decimal drawing units. Create the following labels in Model space at known anchors, using left-justified TEXT for this baseline.

| ID | Entity | Label | Anchor X | Anchor Y | Initial Z | Expected point |
| --- | --- | --- | ---: | ---: | ---: | --- |
| A | TEXT | 12.75 | 100 | 200 | 0 | (100, 200, 12.75) |
| B | MTEXT | 0 | 110 | 200 | 5 | (110, 200, 0) |
| C | TEXT | -3.50 | 120 | 200 | 0 | (120, 200, -3.50) |
| D | MTEXT | 25.10 | 130 | 200 | 0 | (130, 200, 25.10) |
| E | TEXT | ABC | 140 | 200 | 0 | None |
| F | MTEXT | ABC | 150 | 200 | 0 | None |
| G | TEXT in separate layout | 99.00 | 160 | 200 | 0 | None in Model run |

Add a LINE to verify that non-text entities are excluded.

## Procedure

1. Load Create3DPointsFromTexts.lsp via APPLOAD and execute TextTo3DPoints on a fresh copy.
2. All mode: enter A in Model space. Expect four successful creations (A–D), with G excluded. Confirm source labels remain unchanged and verify coordinates in WCS.
3. Individual selection: on a fresh copy press Enter or S, pick A and B, then Enter. Expect two points.
4. Polygon selection: on a fresh copy use WP or CP to select C and D only. Expect two points.
5. Select invalid E/F alone; expect zero created points. Test the no-objects message on a clean tab.
6. Test plain numeric labels with surrounding spaces.
7. Test centered/right/top-left TEXT and MTEXT attachment settings. Verify output XY against TextAlignmentPoint for non-left-justified TEXT, and InsertionPoint for left-justified TEXT and MTEXT. Separately test aligned/fit TEXT, rotation and unusual justification: the intended survey anchor may differ from the property used.
8. Repeat on a disposable copy to document duplicate behavior.
9. Test formatted MTEXT, prefixes and suffixes and locale-dependent numeric formats separately; no support is promised.
10. Use Properties or LIST to compare each output coordinate with its intended anchor and numeric RL. Suggested tolerance for synthetic coordinates: 0.000001 drawing units.

## Record

| Item | Status |
| --- | --- |
| Author demonstration: interactive mode | 120 points reported |
| Author demonstration: All mode | 120 points reported |
| Independent AutoCAD runtime execution | Pending |
| Independent DWG geometry inspection | Pending |
| Complete coordinate/justification verification | Pending |
| Synthetic fixture and edge cases | Pending |

Report actual results with AutoCAD version, commit SHA, coordinates, counts, command output, and a minimal non-confidential example.

Legacy MTEXT-only routine and earlier testing documentation remain in Git history.
