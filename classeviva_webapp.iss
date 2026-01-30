[Setup]
AppName=Classeviva Web App
AppVersion=1.0
DefaultDirName={userpf}\ClassevivaWebApp
DefaultGroupName=ClassevivaWebApp
OutputBaseFilename=ClassevivaWebInstaller
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "installer.ps1"; DestDir: "{app}"; Flags: ignoreversion
Source: ".windows_installer\images\classeviva_studenti.png"; DestDir: "{app}\icons"; Flags: ignoreversion
Source: ".windows_installer\images\classeviva_famiglia.png"; DestDir: "{app}\icons"; Flags: ignoreversion
Source: ".windows_installer\images\classeviva_docenti.png"; DestDir: "{app}\icons"; Flags: ignoreversion
Source: ".windows_installer\python-3.14.2-amd64.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Code]
var
  UserType: Integer;

function InitializeSetup(): Boolean;
begin
  if MsgBox('Vuoi installare come STUDENTE?', mbConfirmation, MB_YESNO) = IDYES then
    UserType := 1
  else if MsgBox('Vuoi installare come FAMIGLIA?', mbConfirmation, MB_YESNO) = IDYES then
    UserType := 2
  else
    UserType := 3;
  Result := True;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  PythonInstaller: string;
  ScriptFile, IconFile, DesktopLink: string;
  ResultCode: Integer;
  WshShell, Shortcut: Variant;
begin
  if CurStep = ssPostInstall then
  begin
    PythonInstaller := ExpandConstant('{tmp}\python-3.14.2-amd64.exe');
    if FileExists(PythonInstaller) then
    begin
      Exec(PythonInstaller, '', '', SW_SHOW, ewWaitUntilTerminated, ResultCode);
    end;

    ScriptFile := ExpandConstant('{app}\installer.ps1');
    case UserType of
      1: IconFile := ExpandConstant('{app}\icons\classeviva_studenti.png');
      2: IconFile := ExpandConstant('{app}\icons\classeviva_famiglia.png');
      3: IconFile := ExpandConstant('{app}\icons\classeviva_docenti.png');
    end;

    Exec('powershell.exe',
         '-ExecutionPolicy Bypass -File "' + ScriptFile + '" -Utenza ' + IntToStr(UserType),
         '', SW_SHOW, ewWaitUntilTerminated, ResultCode);

    DesktopLink := ExpandConstant('{userdesktop}\Classeviva Web App.lnk');
    WshShell := CreateOleObject('WScript.Shell');
    Shortcut := WshShell.CreateShortcut(DesktopLink);
    Shortcut.TargetPath := 'powershell.exe';
    Shortcut.Arguments := '-ExecutionPolicy Bypass -File "' + ScriptFile + '" -Utenza ' + IntToStr(UserType);
    Shortcut.IconLocation := IconFile;
    Shortcut.Save;
  end;
end;
