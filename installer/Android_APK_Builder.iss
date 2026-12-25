[Setup]
AppId={{08B62BB5-E73E-45D9-A791-79F0AB7FE3B8}
AppName=Android APK Builder
AppVersion=1.1.0
DefaultDirName={localappdata}\Programs\Android APK Builder
DefaultGroupName=Android APK Builder
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=..\dist
OutputBaseFilename=Android_APK_Builder_Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=..\assets\app.ico
UninstallDisplayIcon={app}\Android_APK_Builder.exe

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"

[Files]
Source: "..\dist\Android_APK_Builder.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Android APK Builder"; Filename: "{app}\Android_APK_Builder.exe"; IconFilename: "{app}\Android_APK_Builder.exe"; AppUserModelID: "AndroidAPKBuilder.Desktop"
Name: "{autodesktop}\Android APK Builder"; Filename: "{app}\Android_APK_Builder.exe"; IconFilename: "{app}\Android_APK_Builder.exe"; AppUserModelID: "AndroidAPKBuilder.Desktop"; Tasks: desktopicon

[Run]
Filename: "{app}\Android_APK_Builder.exe"; Description: "Launch Android APK Builder"; Flags: nowait postinstall skipifsilent
