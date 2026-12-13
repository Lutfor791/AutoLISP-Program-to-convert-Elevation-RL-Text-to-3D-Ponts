# Convert TEXT & MTEXT Elevation (RL) Labels to 3D Points — AutoLISP

A practical AutoCAD utility that converts numeric TEXT and MTEXT elevation annotations into 3D POINT entities for terrain modelling, survey data preparation and CAD-to-GIS workflows.

**Current version: 2.0 (December 2026).** Developed by Md. Lutfor Rahman.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Video demonstration

The author's approved 67-second Full HD demonstration shows the input labels, interactive selection and All mode, and 3D orbit inspection in Autodesk Civil 3D 2025. AutoCAD reports **120 points created in each run**, on reset input. These are demonstration counts, not an independent coordinate-accuracy assessment.

The video file `TextTo3DPoints_Demo_Final.mp4` is prepared for upload. Once present in the repository root, it can be opened from the repository file list.

## Files

| File | Purpose |
| --- | --- |
| [Create3DPointsFromTexts.lsp](Create3DPointsFromTexts.lsp) | Current routine: `TextTo3DPoints` |
| `RL_Texts_MTexts_without_3DPoints.dwg` | Input drawing, prepared for upload |
| `RL_Texts_MTexts_with_3DPoints.dwg` | Output/reference drawing, prepared for upload |
| `TextTo3DPoints_Demo_Final.mp4` | Approved video, prepared for upload |
| [Create3DPointsFromMovedMText.lsp](Create3DPointsFromMovedMText.lsp) | Legacy MTEXT-only routine |
| [Moved_RL_Texts_and_3DPonts_wth_Grid.dwg](Moved_RL_Texts_and_3DPonts_wth_Grid.dwg) | Legacy example drawing |
| [docs/TESTING.md](docs/TESTING.md) | Verification checklist |
| [CHANGELOG.md](CHANGELOG.md) | Version history |

The two revised DWGs and video are pending binary upload. Both DWGs use the AutoCAD 2007/2008/2009 DWG format.

## Installation and use

1. Open a copy of an input drawing in compatible AutoCAD or Civil 3D on Windows (AutoLISP and ActiveX support required).
2. Run `APPLOAD` and load `Create3DPointsFromTexts.lsp`.
3. Enter `TextTo3DPoints`.
4. At `Convert [Select objects/All in current tab] <Select>:`, press Enter or type S to select objects interactively (individual picks, window, crossing or standard polygon selection). Press Enter to finish. Alternatively, type A to process all TEXT and MTEXT entities in the active Model or Layout tab.
5. The program parses the trimmed label with `distof`, uses `TextAlignmentPoint` for non-left-justified TEXT and `InsertionPoint` for left-justified TEXT and MTEXT, and creates a POINT using the resulting X/Y and numeric Z. It counts successful entity creation.
6. Inspect the output coordinates using Properties or LIST and use 3D Orbit to inspect the elevation distribution.

For example, a numeric label 12.75 at the intended anchor (500, 600) produces a point at (500, 600, 12.75).

In the demonstration, red labels are TEXT, white labels are MTEXT and purple points are generated 3D POINT entities. These colors are drawing conventions; the program does not explicitly set output color or layer. Adjust PDMODE and PDSIZE as needed for visibility.

## Important limitations

- All mode covers the active tab, not every layout in the drawing. Use manual selection to avoid unrelated numeric labels.
- Confirm the alignment anchor represents the intended survey location. In particular, aligned/fit TEXT and unusual justification or MTEXT attachment settings warrant separate checks.
- Parsing depends on distof and drawing conventions; formatted labels, prefixes, suffixes and locale-specific formats are not explicitly normalized.
- Skipped labels and unsuccessful creations are not counted separately. The routine does not deduplicate points; repeat runs can add duplicates.
- The command does not validate coordinate systems, vertical datum or survey accuracy, or generate surfaces, contours or GIS datasets directly.
- Author-supplied execution footage confirms the demonstrated runs; independent AutoCAD execution, DWG geometry inspection and complete XYZ validation have not been performed.

## Applications

Legacy CAD elevation recovery; survey point preparation; subsequent terrain surface and contour generation; CAD-to-GIS elevation-data conversion.

## Author and licensing

Md. Lutfor Rahman — Senior GIS Specialist & Geospatial Analyst.

Both AutoLISP source files (`Create3DPointsFromTexts.lsp` and `Create3DPointsFromMovedMText.lsp`) and their associated software documentation are distributed under the [MIT License](LICENSE).

Copyright (c) 2026 Md. Lutfor Rahman. The sample DWG files and demonstration video are provided for illustration and are not included in this software license unless separately stated. Other proprietary programs are outside its scope.
