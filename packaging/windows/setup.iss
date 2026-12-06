; ICEZ LAUNCHER's Windows installer (Inno Setup 6), built by .github/workflows/launcher.yml:
;   iscc /DAppVersion=1.2.0 /DSource=path\to\horizon-launcher.exe /Odist packaging\windows\setup.iss
; It installs for this user only, without administrator rights, in the same place as install.ps1
; (%LOCALAPPDATA%\Programs\ICEZ LAUNCHER), so either one updates the other's install and the
; launcher's own updates replace the same file. Uninstalling keeps the game, worlds and settings
; (%APPDATA%\horizon-launcher).

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef Source
  #define Source "..\..\launcher\target\release\horizon-launcher.exe"
#endif
#define AppName "ICEZ LAUNCHER"
#define AppExe "horizon-launcher.exe"

[Setup]
AppId={{3C7B1E9A-8D24-4F61-B5A0-7E2C9D4F1A83}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=ICEZ
DefaultDirName={localappdata}\Programs\ICEZ LAUNCHER
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputBaseFilename=ICEZ-Launcher-Setup
SetupIconFile=..\icons\horizon.ico
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
WizardStyle=modern
Compression=lzma2/max
SolidCompression=yes
CloseApplications=force

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#Source}"; DestDir: "{app}"; DestName: "{#AppExe}"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"
Name: "{userdesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
