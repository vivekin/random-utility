## Check what is taking up space

$ParentFolder = "D:\"

# Get files and folders directly inside the parent folder
$Results = foreach ($Item in (Get-ChildItem -Path $ParentFolder -Force)) {

    if ($Item.PSIsContainer) {
        # Calculate total folder size including nested subfolders
        $Size = (Get-ChildItem -Path $Item.FullName -File -Recurse -Force -ErrorAction SilentlyContinue |
                 Measure-Object -Property Length -Sum).Sum

        if ($null -eq $Size) { $Size = 0 }

        $Type = "Folder"
    }
    else {
        $Size = $Item.Length
        $Type = "File"
    }

    [PSCustomObject]@{
        Name     = $Item.Name
        Type     = $Type
        Size_MB  = [math]::Round($Size / 1MB, 2)
        Size_GB  = [math]::Round($Size / 1GB, 3)
    }
}

# Display results sorted by size (largest first)
$Results | Sort-Object Size_MB -Descending | Format-Table -AutoSize
