[CmdletBinding()]
param(
  [ValidateSet('Windows','Portable','All')][string]$Target = 'Windows',
  [ValidateSet('Debug','Release')][string]$Configuration = 'Release',
  [string]$Dotnet,
  [switch]$NoInstall
)
$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'work/MC1271-Launcher-2.3.61-Source'
& (Join-Path $PSScriptRoot 'setup.ps1') -Target $Target -Dotnet $Dotnet -NoInstall:$NoInstall
$system = Get-Command dotnet -CommandType Application -ErrorAction SilentlyContinue
$candidates = @($Dotnet,(Join-Path $source '.tools/dotnet/dotnet.exe'),$system.Source)
foreach ($candidate in $candidates) {
  if ($candidate -and (Test-Path -LiteralPath $candidate -PathType Leaf)) {
    $sdks = & $candidate --list-sdks
    if ($LASTEXITCODE -eq 0 -and $sdks -match '^10\.0\.\d+\s') {
      & (Join-Path $source 'tools/Build.ps1') -Target $Target -Configuration $Configuration -Dotnet $candidate
      return
    }
  }
}
throw '.NET 10 SDK not found after setup.'
