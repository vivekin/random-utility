## Check what is taking up space

$Path = ""

$Results = Get-ChildItem -Path $Path -Force | ForEach-Object {

    if ($_.PSIsContainer) {
        # Folder: calculate only its immediate files, no subfolders
        $Size = (Get-ChildItem -Path $_.FullName -File -Force |
                 Measure-Object -Property Length -Sum).Sum

        if ($null -eq $Size) { $Size = 0 }
    }
    else {
        # File: use its own size
        $Size = $_.Length
    }

    [PSCustomObject]@{
        Name = $_.Name
        Type = if ($_.PSIsContainer) { "Folder" } else { "File" }
        SizeGB = [math]::Round($Size / 1GB, 3)
        SizeMB = [math]::Round($Size / 1MB, 2)
        SizeBytes = $Size
    }
}

$Results | Sort-Object SizeBytes -Descending | Format-Table Name, Type, SizeGB, SizeMB -AutoSize
folders
