# Elevation RL TEXT and MTEXT to AutoCAD 3D Points (AutoLISP)

An AutoLISP utility that converts numeric elevation (Reduced Level, RL) labels stored as AutoCAD **TEXT or MTEXT** into **3D POINT entities**. Each new point uses the label's insertion X/Y coordinates and its parsed numerical value as Z.

Useful for preparing legacy CAD elevation data for subsequent terrain modelling, contour generation and CAD-to-GIS workflows. The utility does not itself generate contours, a terrain surface or a GIS dataset.

## Version 2.0 — proposed update

The author's revised routine adds support for TEXT alongside MTEXT, manual selection, whole-current-tab processing, trimming leading/trailing spaces, and a successful point count. The original routine is retained for compatibility.

| File | Purpose |
| --- | --- |
| `Create3DPointsFromTexts.lsp` | Revised routine; command: `TextTo3DPoints` |
| `Create3DPointsFromMovedMText.lsp` | Legacy MTEXT-only routine; command: `MTextTo3DPoints` |
| `Moved_RL_Texts_and_3DPonts_wth_Grid.dwg` | Existing legacy example drawing |
| `docs/TESTING.md` | Verification procedure and test result record |
| `CHANGELOG.md` | Version history |

## Requirements

- Compatible AutoCAD on Windows with AutoLISP and Visual LISP/ActiveX support.
- Plain numeric TEXT and/or MTEXT labels positioned at the intended survey point X/Y locations.
- Known drawing units, coordinate reference and elevation datum.

## Installation and use

1. Work on a copy of your DWG.
2. Run `APPLOAD` and load `Create3DPointsFromTexts.lsp`.
3. Enter `TextTo3DPoints` in the AutoCAD command line.
4. At the prompt `Convert [Select objects/All in current tab] <Select>:`, choose one of the following:
   - **A** (or **a**): process all TEXT and MTEXT objects in the current Model or Layout tab.
   - **Enter** (default Select): select individual labels, or use standard AutoCAD selection methods such as window/crossing polygon (WP/CP); press Enter when selection is complete.
5. The routine reads each selected label's insertion point and parses its trimmed text with `distof`. It creates a POINT for each successfully parsed elevation and reports the count of successful point creations.
6. Verify output coordinates using Properties or `LIST` before using the points for terrain analysis.

Example: a plain numeric TEXT or MTEXT label reading `12.75` at insertion coordinates (500, 600, 0) produces a point at (500, 600, 12.75).

If point markers are difficult to see, adjust `PDMODE` and `PDSIZE`, then use `REGEN` as needed.

## Author's demonstration drawing

The author provided a revised drawing named `RL_Texts_MTexts.dwg`. Its left-side example contains red TEXT and white MTEXT labels; the right-side example contains those label types together with purple 3D POINT entities. These colors are drawing conventions, not program-defined output colors. The program does not assign a purple layer or color.

The revised DWG is not yet included in this repository. The description above is supplied by the author; the drawing geometry has not been independently inspected in AutoCAD.

## Limitations and validation

- All mode scans the current tab, not every tab of the DWG. Manual selection lets you restrict processing to intended labels.
- Numeric non-elevation annotations may produce unwanted points. Use manual selection when necessary.
- Output X/Y is the ActiveX InsertionPoint, not necessarily the visual alignment anchor of justified TEXT; verify non-left-justified TEXT, rotated labels and MTEXT attachment settings.
- Formatting codes, prefixes, suffixes, multiline text, units and locale-specific decimal formats are not explicitly normalized. Parsing depends on `distof` and drawing conventions.
- Only successful point creation is counted; skipped or failed objects are not reported separately.
- The program does not modify the original labels, validate a coordinate reference system or elevation datum, deduplicate existing points or guarantee survey accuracy.
- Repeated runs can create duplicate points.
- The revised source was supplied by the author and reviewed statically; independent AutoCAD runtime testing has not been performed. See [testing](docs/TESTING.md).

## Intended applications

- Preparing elevation point data from legacy CAD annotations
- Supporting subsequent 3D terrain modelling and contour workflows
- Preparing CAD-to-GIS elevation data for independent verification and conversion

**Author:** Lutfor Rahman — Senior GIS Specialist | ArcGIS Mapping, Geodatabase & Web GIS.
