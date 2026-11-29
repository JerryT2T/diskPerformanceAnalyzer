# Changelog

## 0.5.0 (alpha)

- Chart: drag-to-average range, clickable legend, polished Live view.

## 0.4.1 (alpha)

- OS-neutral paths in the Linux platform tests (no user-visible change).

## 0.4.0 (alpha)

- Windows settings flyout: install to your profile, Start menu entry, start with Windows.

## Release pipeline

- Channel tags `alpha|beta|stable/vX.Y.Z` publish through release-kit into this repo's Releases. Assets now have versionless names (`DiskPerformanceAnalyzer-x64.exe`, `-portable-x64.zip`, `-linux-x64`, `.tar.gz`) plus `SHA256SUMS.txt` and `latest.json`; the portable zip no longer contains `.pdb` files.
- 0.4.x was never published on its own; 0.5.0 includes everything since 0.3.0.

## 0.3.0 and earlier

See the GitHub Releases page (v0.1.0 - v0.3.0).
