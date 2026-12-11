# Changelog

## 2.0 — proposed update (2026-12-11)

- Add the author's `Create3DPointsFromTexts.lsp` routine and `TextTo3DPoints` command.
- Support numeric TEXT and MTEXT.
- Offer manual selection or all eligible labels in the current tab.
- Trim leading and trailing spaces before numeric parsing.
- Count only successful POINT creations.
- Expand installation and verification documentation.

Independent AutoCAD runtime testing is pending. The original MTEXT-only routine remains available. The version number is a proposed documentation convention, not an existing tagged GitHub release.

## 1.0 — original routine

- Convert numeric MTEXT labels in the active tab to 3D points with `MTextTo3DPoints`.
- Retain original labels and use insertion X/Y with parsed text as Z.
