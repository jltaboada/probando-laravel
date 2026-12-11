$src = 'D:\probandolaravel\_tmp_laravel'
$dst = 'D:\probandolaravel'
Get-ChildItem -Path $src -Force | ForEach-Object {
    $target = Join-Path $dst $_.Name
    if (Test-Path $target) {
        if ($_.PSIsContainer) {
            Remove-Item -Path $target -Recurse -Force
        } else {
            Remove-Item -Path $target -Force
        }
    }
    Move-Item -Path $_.FullName -Destination $target -Force
}
Remove-Item -Path $src -Recurse -Force
Write-Host 'Files moved successfully.'