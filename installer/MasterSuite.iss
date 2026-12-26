; NutsoSix Master Suite: one installer for s3060-AN-Synergy (+ MO), Aether NAM
; Tape (+ MO, Return), FMX StemDrive (+ MO), StemDrive Console and StemDrive Return.
; Packs the released files from release\<product>-v<version> unchanged.
; For an update: change the versions below, in GUIDE.txt, and SuiteVersion.
; Artwork: make_art.ps1.  Compile: ISCC.exe MasterSuite.iss
; Test without admin: Setup.exe /VERYSILENT /CURRENTUSER /DIR=<dir> /VST3DIR=<dir>
; A plugin that is already installed in a NEWER version is left alone.

#define SuiteVersion "1.1.0"
#define SynVer "3.0.0"
#define AetVer "0.22.1"
#define FmxVer "0.3.0"
#define ConVer "0.8.3"
#define RetVer "0.8.1"
#define Root "..\..\.."
#define Syn Root + "\release\s3060-AN-Synergy-v" + SynVer
#define Aet Root + "\release\AetherNam-v" + AetVer
#define Fmx Root + "\release\FmxStemDrive-v" + FmxVer
#define Con Root + "\release\StemDriveConsole-v" + ConVer

[Setup]
AppId={{7A0C5E52-3B1D-4C67-9E0F-5D2A6B8C1F36}
AppName=NutsoSix Master Suite
AppVersion={#SuiteVersion}
AppVerName=NutsoSix Master Suite {#SuiteVersion}
AppPublisher=NutsoSix
AppPublisherURL=https://github.com/NutsoSix
AppSupportURL=https://github.com/NutsoSix
DefaultDirName={autopf}\NutsoSix\Master Suite
DefaultGroupName=NutsoSix Master Suite
DisableProgramGroupPage=yes
DisableDirPage=no
DisableWelcomePage=no
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog commandline
OutputDir={#Root}\release
OutputBaseFilename=NutsoSix-MasterSuite-{#SuiteVersion}-Windows-Setup
LicenseFile={#Aet}\LICENSE.txt
InfoBeforeFile=GUIDE.txt
SetupIconFile=icon.ico
UninstallDisplayIcon={app}\icon.ico
UninstallDisplayName=NutsoSix Master Suite {#SuiteVersion}
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
CloseApplications=yes
CloseApplicationsFilter=*.exe,*.vst3
WizardStyle=modern dark
WizardBackColor=#14161A
WizardImageFile=side@1x.png,side@2x.png,side@3x.png
WizardSmallImageFile=small@1x.png,small@2x.png,small@3x.png
WizardSizePercent=120
VersionInfoVersion={#SuiteVersion}.0
VersionInfoCompany=NutsoSix
VersionInfoDescription=NutsoSix Master Suite installer
VersionInfoProductName=NutsoSix Master Suite
VersionInfoProductVersion={#SuiteVersion}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Messages]
WelcomeLabel1=NutsoSix Master Suite
WelcomeLabel2=One setup for all of these. Pick what you want:%n%n  •  s3060-AN-Synergy {#SynVer} and MO: drum sampler through Aether NAM%n  •  Aether NAM Tape {#AetVer}, MO and Return: NAM, tape, studio chain%n  •  FMX StemDrive {#FmxVer} and MO: stem console with Flow Spaces%n  •  StemDrive Console {#ConVer}: stem console with NAM inserts%n  •  StemDrive Return {#RetVer}: a stem on its own DAW track%n%nClose your DAW before continuing, so the plugins can be replaced.
InfoBeforeLabel=What each plugin does, how it sounds and how to use it. The guide is installed too.
SelectDirLabel3=Setup will install the standalone apps and the manuals into this folder. (The VST3 plugins get their own page next.)

[Types]
Name: "full"; Description: "Everything: all plugins and standalone apps"
Name: "plugins"; Description: "VST3 plugins only"
Name: "custom"; Description: "Custom"; Flags: iscustom

[Components]
Name: "syn"; Description: "s3060-AN-Synergy {#SynVer} (drum sampler, instrument)"; Types: full plugins
Name: "synmo"; Description: "s3060-AN-Synergy MO {#SynVer} (multi-out)"; Types: full plugins
Name: "aet"; Description: "Aether NAM Tape {#AetVer} (effect)"; Types: full plugins
Name: "aetmo"; Description: "Aether NAM MO {#AetVer} (multi-out instrument)"; Types: full plugins
Name: "aetret"; Description: "Aether NAM Return {#AetVer} (a stem through its own full chain)"; Types: full plugins
Name: "fmx"; Description: "FMX StemDrive {#FmxVer} (effect)"; Types: full plugins
Name: "fmxmo"; Description: "FMX StemDrive MO {#FmxVer} (multi-out instrument)"; Types: full plugins
Name: "con"; Description: "StemDrive Console {#ConVer} (effect)"; Types: full plugins
Name: "ret"; Description: "StemDrive Return {#RetVer} (a stem on its own track)"; Types: full plugins
Name: "apps"; Description: "Standalone apps (ASIO / Windows Audio)"; Types: full
Name: "apps\syn"; Description: "s3060-AN-Synergy"; Types: full
Name: "apps\aet"; Description: "Aether NAM Tape"; Types: full
Name: "apps\fmx"; Description: "FMX StemDrive"; Types: full
Name: "apps\con"; Description: "StemDrive Console"; Types: full

[Tasks]
Name: "desktopicon"; Description: "Create desktop shortcuts for the standalone apps"; GroupDescription: "{cm:AdditionalIcons}"; Components: apps; Flags: unchecked

[InstallDelete]
; Replace each bundle cleanly, unless a newer version is installed.
Type: filesandordirs; Name: "{code:GetVst3Dir}\s3060-AN-Synergy.vst3"; Components: syn; Check: NotNewer('s3060-AN-Synergy', '{#SynVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\s3060-AN-Synergy MO.vst3"; Components: synmo; Check: NotNewer('s3060-AN-Synergy MO', '{#SynVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\Aether NAM Tape.vst3"; Components: aet; Check: NotNewer('Aether NAM Tape', '{#AetVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\Aether NAM MO.vst3"; Components: aetmo; Check: NotNewer('Aether NAM MO', '{#AetVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\Aether NAM Return.vst3"; Components: aetret; Check: NotNewer('Aether NAM Return', '{#AetVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\FMX StemDrive.vst3"; Components: fmx; Check: NotNewer('FMX StemDrive', '{#FmxVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\FMX StemDrive MO.vst3"; Components: fmxmo; Check: NotNewer('FMX StemDrive MO', '{#FmxVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\StemDrive Console.vst3"; Components: con; Check: NotNewer('StemDrive Console', '{#ConVer}')
Type: filesandordirs; Name: "{code:GetVst3Dir}\StemDrive Return.vst3"; Components: ret; Check: NotNewer('StemDrive Return', '{#RetVer}')

[Files]
; Same-product binaries sit next to each other: they share most of their data.
Source: "{#Syn}\VST3\s3060-AN-Synergy.vst3\*"; DestDir: "{code:GetVst3Dir}\s3060-AN-Synergy.vst3"; Components: syn; Check: NotNewer('s3060-AN-Synergy', '{#SynVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Syn}\VST3\s3060-AN-Synergy MO.vst3\*"; DestDir: "{code:GetVst3Dir}\s3060-AN-Synergy MO.vst3"; Components: synmo; Check: NotNewer('s3060-AN-Synergy MO', '{#SynVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Syn}\Standalone\s3060-AN-Synergy.exe"; DestDir: "{app}"; Components: apps\syn; Flags: ignoreversion
Source: "{#Aet}\VST3\Aether NAM Tape.vst3\*"; DestDir: "{code:GetVst3Dir}\Aether NAM Tape.vst3"; Components: aet; Check: NotNewer('Aether NAM Tape', '{#AetVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Aet}\VST3\Aether NAM MO.vst3\*"; DestDir: "{code:GetVst3Dir}\Aether NAM MO.vst3"; Components: aetmo; Check: NotNewer('Aether NAM MO', '{#AetVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Aet}\VST3\Aether NAM Return.vst3\*"; DestDir: "{code:GetVst3Dir}\Aether NAM Return.vst3"; Components: aetret; Check: NotNewer('Aether NAM Return', '{#AetVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Aet}\Standalone\Aether NAM Tape.exe"; DestDir: "{app}"; Components: apps\aet; Flags: ignoreversion
Source: "{#Fmx}\VST3\FMX StemDrive.vst3\*"; DestDir: "{code:GetVst3Dir}\FMX StemDrive.vst3"; Components: fmx; Check: NotNewer('FMX StemDrive', '{#FmxVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Fmx}\VST3\FMX StemDrive MO.vst3\*"; DestDir: "{code:GetVst3Dir}\FMX StemDrive MO.vst3"; Components: fmxmo; Check: NotNewer('FMX StemDrive MO', '{#FmxVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Fmx}\Standalone\FMX StemDrive.exe"; DestDir: "{app}"; Components: apps\fmx; Flags: ignoreversion
Source: "{#Con}\VST3\StemDrive Console.vst3\*"; DestDir: "{code:GetVst3Dir}\StemDrive Console.vst3"; Components: con; Check: NotNewer('StemDrive Console', '{#ConVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Con}\Standalone\StemDrive Console.exe"; DestDir: "{app}"; Components: apps\con; Flags: ignoreversion
Source: "{#Fmx}\VST3\StemDrive Return.vst3\*"; DestDir: "{code:GetVst3Dir}\StemDrive Return.vst3"; Components: ret; Check: NotNewer('StemDrive Return', '{#RetVer}'); Flags: ignoreversion recursesubdirs createallsubdirs
Source: "icon.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "GUIDE.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Syn}\Documentation\*"; DestDir: "{app}\Documentation\s3060-AN-Synergy"; Components: syn synmo apps\syn; Flags: ignoreversion
Source: "{#Syn}\CHANGELOG.md"; DestDir: "{app}\Documentation\s3060-AN-Synergy"; Components: syn synmo apps\syn; Flags: ignoreversion
Source: "{#Syn}\README.md"; DestDir: "{app}\Documentation\s3060-AN-Synergy"; Components: syn synmo apps\syn; Flags: ignoreversion
Source: "{#Aet}\*.md"; DestDir: "{app}\Documentation\Aether NAM Tape"; Components: aet aetmo aetret apps\aet; Flags: ignoreversion
Source: "{#Aet}\*.txt"; DestDir: "{app}\Documentation\Aether NAM Tape"; Components: aet aetmo aetret apps\aet; Flags: ignoreversion
Source: "{#Fmx}\*.md"; DestDir: "{app}\Documentation\FMX StemDrive"; Components: fmx fmxmo ret apps\fmx; Flags: ignoreversion
Source: "{#Fmx}\*.txt"; DestDir: "{app}\Documentation\FMX StemDrive"; Components: fmx fmxmo ret apps\fmx; Flags: ignoreversion
Source: "{#Con}\*.md"; DestDir: "{app}\Documentation\StemDrive Console"; Components: con apps\con; Flags: ignoreversion
Source: "{#Con}\*.txt"; DestDir: "{app}\Documentation\StemDrive Console"; Components: con apps\con; Flags: ignoreversion

[Icons]
Name: "{group}\s3060-AN-Synergy"; Filename: "{app}\s3060-AN-Synergy.exe"; Components: apps\syn
Name: "{autodesktop}\s3060-AN-Synergy"; Filename: "{app}\s3060-AN-Synergy.exe"; Components: apps\syn; Tasks: desktopicon
Name: "{group}\Aether NAM Tape"; Filename: "{app}\Aether NAM Tape.exe"; Components: apps\aet
Name: "{autodesktop}\Aether NAM Tape"; Filename: "{app}\Aether NAM Tape.exe"; Components: apps\aet; Tasks: desktopicon
Name: "{group}\FMX StemDrive"; Filename: "{app}\FMX StemDrive.exe"; Components: apps\fmx
Name: "{autodesktop}\FMX StemDrive"; Filename: "{app}\FMX StemDrive.exe"; Components: apps\fmx; Tasks: desktopicon
Name: "{group}\StemDrive Console"; Filename: "{app}\StemDrive Console.exe"; Components: apps\con
Name: "{autodesktop}\StemDrive Console"; Filename: "{app}\StemDrive Console.exe"; Components: apps\con; Tasks: desktopicon
Name: "{group}\Guide - sound and use"; Filename: "{app}\GUIDE.txt"
Name: "{group}\Manuals"; Filename: "{app}\Documentation"
Name: "{group}\Uninstall NutsoSix Master Suite"; Filename: "{uninstallexe}"; IconFilename: "{app}\icon.ico"

[Run]
Filename: "{app}\GUIDE.txt"; Description: "Read the guide: sound and use"; Flags: postinstall skipifsilent shellexec nowait
Filename: "{code:GetVst3Dir}"; Description: "Open the VST3 folder"; Flags: postinstall skipifsilent shellexec nowait unchecked

[Code]
var
  Vst3Page: TInputDirWizardPage;
  Kept: String;

function DefaultVst3Dir: String;
begin
  if IsAdminInstallMode then
    Result := ExpandConstant('{commoncf64}\VST3')
  else
    Result := ExpandConstant('{localappdata}\Programs\Common\VST3');
end;

procedure InitializeWizard;
var
  Initial: String;
begin
  Vst3Page := CreateInputDirPage(wpSelectDir, 'VST3 Plugin Folder',
    'Where should the VST3 plugins be installed?',
    'The standard VST3 folder is scanned by every DAW. If you choose another folder, ' +
    'add it to your DAW''s plugin paths.', False, '');
  Vst3Page.Add('VST3 folder:');
  Initial := ExpandConstant('{param:VST3DIR|}');
  if Initial = '' then
    Initial := GetPreviousData('Vst3Dir', DefaultVst3Dir);
  Vst3Page.Values[0] := Initial;
end;

procedure RegisterPreviousData(PreviousDataKey: Integer);
begin
  SetPreviousData(PreviousDataKey, 'Vst3Dir', Vst3Page.Values[0]);
end;

function GetVst3Dir(Param: String): String;
begin
  Result := RemoveBackslashUnlessRoot(Vst3Page.Values[0]);
end;

{ False when the plugin folder already holds a newer version than Ver. }
function NotNewer(Name, Ver: String): Boolean;
var
  Have, Ours: Int64;
begin
  Result := True;
  if GetPackedVersion(GetVst3Dir('') + '\' + Name + '.vst3\Contents\x86_64-win\' + Name + '.vst3', Have) and
     StrToVersion(Ver, Ours) then
    Result := ComparePackedVersion(Have, Ours) <= 0;
end;

procedure NoteKept(Comp, Name, Ver: String);
begin
  if WizardIsComponentSelected(Comp) and not NotNewer(Name, Ver) then
    Kept := Kept + '    ' + Name + #13#10;
end;

procedure FindKept;
begin
  Kept := '';
  NoteKept('syn', 's3060-AN-Synergy', '{#SynVer}');
  NoteKept('synmo', 's3060-AN-Synergy MO', '{#SynVer}');
  NoteKept('aet', 'Aether NAM Tape', '{#AetVer}');
  NoteKept('aetmo', 'Aether NAM MO', '{#AetVer}');
  NoteKept('aetret', 'Aether NAM Return', '{#AetVer}');
  NoteKept('fmx', 'FMX StemDrive', '{#FmxVer}');
  NoteKept('fmxmo', 'FMX StemDrive MO', '{#FmxVer}');
  NoteKept('con', 'StemDrive Console', '{#ConVer}');
  NoteKept('ret', 'StemDrive Return', '{#RetVer}');
end;

function HasWebView2: Boolean;
var
  V: String;
begin
  Result :=
    (RegQueryStringValue(HKLM, 'SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', V) and (V <> '') and (V <> '0.0.0.0')) or
    (RegQueryStringValue(HKCU, 'Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', V) and (V <> '') and (V <> '0.0.0.0'));
end;

function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo, MemoTypeInfo,
  MemoComponentsInfo, MemoGroupInfo, MemoTasksInfo: String): String;
begin
  FindKept;
  Result := 'Install locations:' + NewLine +
            Space + 'VST3 plugins:  ' + GetVst3Dir('') + NewLine +
            Space + 'Apps and manuals:  ' + ExpandConstant('{app}') + NewLine;
  if Kept <> '' then
    Result := Result + NewLine + 'Already installed in a newer version, left as they are:' + NewLine + Kept;
  if not HasWebView2 then
    Result := Result + NewLine + 'Note: the Microsoft Edge WebView2 Runtime was not found. Synergy and the ' +
              'StemDrive consoles need it: get it from microsoft.com/edge/webview2.' + NewLine;
  if MemoComponentsInfo <> '' then Result := Result + NewLine + MemoComponentsInfo + NewLine;
  if MemoTasksInfo <> '' then Result := Result + NewLine + MemoTasksInfo + NewLine;
end;
