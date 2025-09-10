# Define the file types to search for
$imageTypes = '*.jpg', '*.png', '*.gif', '*.bmp', '*.tiff'

# Specify the directory to start the search (e.g., root of C drive)
$startDirectory = 'C:\'

# Specify a local directory on the desktop to store the collected files
$desktopPath = [System.Environment]::GetFolderPath('Desktop')
$tempDirectory = "$desktopPath\CollectedImages"
if (!(Test-Path -Path $tempDirectory)) {
    New-Item -ItemType Directory -Path $tempDirectory -Force
}

# Find all image files in the system (recursively from the start directory) and copy them to the temporary directory
$imageFiles = Get-ChildItem -Path $startDirectory -Recurse -Include $imageTypes -ErrorAction SilentlyContinue
foreach ($file in $imageFiles) {
    $destination = Join-Path -Path $tempDirectory -ChildPath $file.Name
    try {
        Copy-Item -Path $file.FullName -Destination $destination -ErrorAction Stop
    } catch {
        Write-Output "Failed to copy $($file.FullName): $($_.Exception.Message)"
    }
}
