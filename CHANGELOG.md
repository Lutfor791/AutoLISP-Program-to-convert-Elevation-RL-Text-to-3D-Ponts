# Changelog

## Unreleased — 2026-12-18

- Simplify the legacy MTEXT-only routine filename to `Create3DPointsFromMText.lsp` and update the README links and licensing reference. The source code and `MTextTo3DPoints` command are unchanged.

## 2.0 — 2026-12-13

- Publish the author's updated `Create3DPointsFromTexts.lsp` and `TextTo3DPoints` command.
- Convert both numeric TEXT and MTEXT labels to 3D POINT entities.
- Offer interactive object selection (default/S) or All (A) in the current tab.
- Use TextAlignmentPoint for non-left-justified TEXT and InsertionPoint for left-justified TEXT and MTEXT.
- Trim surrounding spaces and count successful POINT creation.
- Document the author's recorded Civil 3D 2025 demonstration: 120 points in each selection mode.
- Include separate before/after DWG sample drawings and the approved captioned MP4 demonstration (uploaded to the main branch).
- Retain the original MTEXT-only program and example.
- Adopt the MIT License for both AutoLISP versions and their associated software documentation, with the author's explicit approval.

Independent coordinate verification remains pending. The release version identifier is `v2.0.0`.

## 1.0 — original routine

- Convert numeric MTEXT in the current drawing tab with `MTextTo3DPoints`.
- Preserve labels and use insertion X/Y and parsed elevation for the new point.
