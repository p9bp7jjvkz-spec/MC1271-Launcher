[CmdletBinding()]
param([ValidateSet('Windows','Portable','All')][string]$Target = 'Windows',[string]$Dotnet,[switch]$NoInstall)
$ErrorActionPreference = 'Stop'
$from = Join-Path $PSScriptRoot 'MC1271-Launcher-2.3.61-Source.zip'
$to = Join-Path $PSScriptRoot 'work'
$source = Join-Path $to 'MC1271-Launcher-2.3.61-Source'
$expected = ((Get-Content (Join-Path $PSScriptRoot 'SHA256SUMS.txt') -Raw).Trim() -split '\s+')[0]
if ((Get-FileHash -Path $from -Algorithm SHA256).Hash -ine $expected){throw 'Source ZIP checksum mismatch.'}
if (!(Test-Path -LiteralPath $source)) {
  [void](New-Item -ItemType Directory -Path $to -Force)
  $stage=Join-Path $to ('.stage-'+[Guid]::NewGuid().ToString('N'))
  Expand-Archive -LiteralPath $from -DestinationPath $stage
  Move-Item -LiteralPath (Join-Path $stage 'MC1271-Launcher-2.3.61-Source') -Destination $source
  Remove-Item -LiteralPath $stage
}
$argsForSetup=@{Target=$Target;NoInstall=$NoInstall}
if($Dotnet){$argsForSetup['Dotnet']=$Dotnet}
& (Join-Path $source 'tools/Prepare.ps1') @argsForSetup
