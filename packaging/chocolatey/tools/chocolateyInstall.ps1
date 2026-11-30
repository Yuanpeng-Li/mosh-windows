$ErrorActionPreference = 'Stop'
$architecture = $env:PROCESSOR_ARCHITEW6432
if (!$architecture) { $architecture = $env:PROCESSOR_ARCHITECTURE }
if ($architecture -ne 'AMD64' -or (Get-OSArchitectureWidth -Compare 32)) {
    throw 'Mosh for Windows requires x64 Windows.'
}

$packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    unzipLocation = $PSScriptRoot
    url64bit      = 'https://github.com/Yuanpeng-Li/mosh-windows/releases/download/v0.3.0/mosh-windows-x64-v0.3.0.zip'
    checksum64    = '6cb0fb51c135185de75c2117d8cc2969892d6d8da6b6f80d6bdf01a6cdbbe18b'
    checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

# Route the release's self-update command back to the package manager.
Copy-Item -LiteralPath "$PSScriptRoot/managed-update.ps1" -Destination "$PSScriptRoot/mosh/mosh-update.ps1" -Force
