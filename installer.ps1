param (
    [string]$Operazione = "installazione",
    [string]$Utenza = "1"
)

$home = [Environment]::GetFolderPath("UserProfile")
$cvvFolder = "$home\.cvv"
$iconsFolder = "$cvvFolder\icons"

function Scarica-File($url, $dest) {
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
}

function Installa-PySide6 {
    try {
        python -c "import PySide6" 2>$null
    } catch {
        & python -m pip install --upgrade pip
        & python -m pip install pyside6
    }
}

if ($Operazione -eq "installazione") {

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

    Installa-PySide6

    $desktopFile = "$home\Desktop\$desktopName.lnk"
    $WshShell = New-Object -ComObject WScript.Shell
    $shortcut = $WshShell.CreateShortcut($desktopFile)
    $shortcut.TargetPath = "python.exe"
    $shortcut.Arguments = $scriptPath
    $shortcut.IconLocation = $iconPath
    $shortcut.Save()
}

elseif ($Operazione -eq "rimozione") {
    Remove-Item -Path $cvvFolder -Recurse -Force -ErrorAction SilentlyContinue
    Get-ChildItem "$home\Desktop" -Filter "Classeviva Web*" | Remove-Item -Force
}
