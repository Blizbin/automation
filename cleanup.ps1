[CmdletBinding(SupportsShouldProcess)]
param()

$folders = @(
    $env:TEMP,
    "$env:SystemRoot\Temp"
)

$cutoff = (Get-Date).AddDays(-7)

foreach ($folder in $folders) {
    if (Test-Path $folder) {
        Get-ChildItem -Path $folder -Recurse -Force -ErrorAction SilentlyContinue |
            Where-Object { -not $_.PSIsContainer -and $_.LastWriteTime -lt $cutoff } |
            ForEach-Object {
                if ($PSCmdlet.ShouldProcess($_.FullName, "Remove")) {
                    Remove-Item $_.FullName -Force -ErrorAction SilentlyContinue
                }
            }
    }
}

Write-Host "Cleanup complete."
