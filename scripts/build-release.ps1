# Builds every release asset into dist/ (same names as .github/workflows/release.yml). Used by release-local.ps1.
# Linux binaries are cross-published from Windows (no --probe run: that is CI's job).
param([Parameter(Mandatory)][string]$Version, [string]$Out = 'dist')
$ErrorActionPreference = 'Stop'
Remove-Item -Recurse -Force $Out, publish-win, publish-linux -ErrorAction SilentlyContinue
New-Item -ItemType Directory $Out | Out-Null
dotnet test DiskPerformanceAnalyzer.sln -c Release
if ($LASTEXITCODE) { throw 'tests failed' }
foreach ($rid in 'win-x64', 'linux-x64') {
  $dir = if ($rid -eq 'win-x64') { 'publish-win' } else { 'publish-linux' }
  dotnet publish src/DiskPerformanceAnalyzer -c Release -r $rid --self-contained -p:PublishSingleFile=true `
    -p:IncludeNativeLibrariesForSelfExtract=true -p:Version=$Version -o $dir
  if ($LASTEXITCODE) { throw "publish $rid failed" }
}
Copy-Item publish-win/DiskPerformanceAnalyzer.exe "$Out/DiskPerformanceAnalyzer-x64.exe"
Get-ChildItem publish-win -File | Where-Object Extension -ne '.pdb' | Compress-Archive -DestinationPath "$Out/DiskPerformanceAnalyzer-portable-x64.zip"
Copy-Item publish-linux/DiskPerformanceAnalyzer "$Out/DiskPerformanceAnalyzer-linux-x64"
tar -C publish-linux --exclude='*.pdb' -czf "$Out/DiskPerformanceAnalyzer-linux-x64.tar.gz" .
Get-ChildItem $Out | Select-Object Name, Length
