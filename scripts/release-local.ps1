<#
  Local fallback for .github/workflows/release.yml (no Actions minutes / workflow failed) and the way to publish a tag locally.
  Builds from the tag's commit in a temp worktree and publishes into this repo's Releases with your `gh` login.
    pwsh scripts/release-local.ps1 -Tag alpha/v0.5.0 [-KitPath P:\Projects\release-kit] [-DryRun]
  Promote an existing version without rebuilding:
    node <release-kit>/scripts/publish-local.mjs promote --repo JerryT2T/diskPerformanceAnalyzer --version 0.5.0 --to stable
#>
param(
  [Parameter(Mandatory)][string]$Tag,
  [string]$KitRef = 'v1',
  [string]$KitPath = '',
  [switch]$DryRun
)
$ErrorActionPreference = 'Stop'
if ($Tag -notmatch '^(alpha|beta|stable)/v(.+)$') { throw "Tag must look like alpha|beta|stable/vX.Y.Z, got '$Tag'" }
$p = @{
  Tag = $Tag; AppId = 'diskPerformanceAnalyzer'; DisplayName = 'Disk Performance Analyzer'
  ReleaseRepo = 'JerryT2T/diskPerformanceAnalyzer'
  BuildCommand = "Copy-Item -Force '$PSScriptRoot/build-release.ps1' ./build-release.ps1; ./build-release.ps1 -Version $($Matches[2])"; DistDir = 'dist'
  Files = 'DiskPerformanceAnalyzer-x64.exe,DiskPerformanceAnalyzer-portable-x64.zip,DiskPerformanceAnalyzer-linux-x64,DiskPerformanceAnalyzer-linux-x64.tar.gz'
  KitRef = $KitRef
}
if ($KitPath) { $p.KitPath = $KitPath }
if ($DryRun) { $p.DryRun = $true }
& "$PSScriptRoot/release-local-core.ps1" @p
