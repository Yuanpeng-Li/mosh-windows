param([switch] $Check)
if ($Check) {
    Write-Output 'Run choco outdated to check for Chocolatey package updates.'
} else {
    Write-Output 'Run choco upgrade mosh-windows to update this installation.'
}
