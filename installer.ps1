param (
    [string]$Operazione = "installazione",
    [string]$Utenza = "1"
)

$linea = "=" * 80
function Write-Centered($text) {
    $spazi = [Math]::Floor((80 - $text.Length) / 2)
    Write-Host (" " * $spazi + $text)
}

$home = [Environment]::GetFolderPath("UserProfile")
$cvvFolder = "$home\.cvv"
$iconsFolder = "$cvvFolder\icons"

function Scarica-File($url, $dest) {
    Invoke-WebRequest -Uri $url -OutFile $dest
}

if ($Operazione -eq "installazione") {
    Write-Host $linea
    Write-Centered "Installazione Classeviva Web App"
    Write-Host $linea

    New-Item -ItemType Directory -Path $iconsFolder -Force | Out-Null

    switch ($Utenza) {
        "1" {
            $scriptPath = "$cvvFolder\classeviva_webstudenti.py"
            $iconPath = "$iconsFolder\classeviva_studenti.png"
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webstudenti.py" $scriptPath
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_studenti.png" $iconPath
            $desktopName = "Classeviva Web Studenti"
        }
        "2" {
            $scriptPath = "$cvvFolder\classeviva_webfamiglia.py"
            $iconPath = "$iconsFolder\classeviva_famiglia.png"
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webfamiglia.py" $scriptPath
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_famiglia.png" $iconPath
            $desktopName = "Classeviva Web Famiglia"
        }
        "3" {
            $scriptPath = "$cvvFolder\classeviva_webdocenti.py"
            $iconPath = "$iconsFolder\classeviva_docenti.png"
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/main/classeviva_webdocenti.py" $scriptPath
            Scarica-File "https://codeberg.org/veronne2010/classeviva_linuxwebapp/raw/branch/images/classeviva_docenti.png" $iconPath
            $desktopName = "Classeviva Web Docenti"
        }
    }

    # Creazione collegamento desktop
    $desktopFile = "$home\Desktop\$desktopName.lnk"
    $WshShell = New-Object -ComObject WScript.Shell
    $shortcut = $WshShell.CreateShortcut($desktopFile)
    $shortcut.TargetPath = "python.exe"
    $shortcut.Arguments = $scriptPath
    $shortcut.IconLocation = $iconPath
    $shortcut.Save()
}

elseif ($Operazione -eq "rimozione") {
    Write-Host $linea
    Write-Centered "Rimozione Classeviva Web App"
    Write-Host $linea
    Remove-Item -Path $cvvFolder -Recurse -Force -ErrorAction SilentlyContinue
    Get-ChildItem "$home\Desktop" -Filter "Classeviva Web*" | Remove-Item -Force
}
