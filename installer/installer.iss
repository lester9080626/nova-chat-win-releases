; Inno Setup 6 script for Nova Chat (Windows x64)
; Run with Inno Setup Compiler (ISCC.exe) after dotnet publish has produced dist\NovaChat-<version>-win-x64\
; The build workflow passes the project's version with /DAppVersion=X.Y.Z; the default below is
; only used when the script is compiled by hand.
#ifndef AppVersion
  #define AppVersion "2.0.1"
#endif

[Setup]
AppName=Nova Chat
AppVersion={#AppVersion}
AppPublisher=VLT
AppPublisherURL=https://nova-chat.ai-sandbox.win
AppSupportURL=https://github.com/lester9080626/nova-chat-win-releases/issues
AppUpdatesURL=https://github.com/lester9080626/nova-chat-win-releases/releases
DefaultDirName={autopf}\Nova Chat
DefaultGroupName=Nova Chat
DisableProgramGroupPage=yes
OutputDir=installer-output
OutputBaseFilename=NovaChat-{#AppVersion}-win-x64-setup
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
CloseApplications=force
RestartApplications=no
UninstallDisplayIcon={app}\WinFormsApp1.exe
SetupIconFile=..\WinFormsApp1\Assets\NovaAI.ico
WizardStyle=modern
WizardImageFile=shared\assets\wizard-sidebar.bmp
WizardSmallImageFile=shared\assets\wizard-header.bmp
LicenseFile=shared\assets\eula.txt

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Messages]
WelcomeLabel1=Welcome to Nova Chat {#AppVersion}
WelcomeLabel2=Published by VLT.%n%nYour local-first AI desktop companion. Run models privately on your own device or connect your own online AI provider.%n%n• Installs the Nova Chat desktop application.%n• Lets you optionally queue local AI, neural voice, and speech add-ons for first launch.%n• Keeps your existing chats, settings, and downloaded models safe when upgrading.%n%nClick Next to continue, or Cancel to exit Setup.

[Types]
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "core"; Description: "Nova Chat Core App (required)"; Types: custom; Flags: fixed
Name: "localai"; Description: "Local AI Engine — llama.cpp (~35 MB, downloaded on first launch)"; Flags: checkablealone
Name: "localai\model"; Description: "Default Local AI Model — Gemma 4 E4B (~5 GB, downloaded on first launch)"
Name: "kokoro"; Description: "Kokoro-82M Neural Voice Pack — Read Aloud TTS (~135 MB, downloaded on first launch)"
Name: "whisper"; Description: "Whisper Speech-to-Text Model — Small (~190 MB, downloaded on first launch)"

[Tasks]
; Only prompt for Launch at Startup on fresh installs; upgrades preserve the user's Settings choice.
Name: "startup"; Description: "Launch Nova Chat when I sign in"; GroupDescription: "Optional tasks:"; Check: IsFirstInstall
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "Optional tasks:"; Flags: unchecked

[Files]
Source: "..\dist\NovaChat-{#AppVersion}-win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{group}\Nova Chat"; Filename: "{app}\WinFormsApp1.exe"
Name: "{group}\{cm:UninstallProgram,Nova Chat}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Nova Chat"; Filename: "{app}\WinFormsApp1.exe"; Tasks: desktopicon

[Registry]
; Only register Launch at Startup when selected on a fresh install.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "NovaChat"; ValueData: """{app}\WinFormsApp1.exe"""; Flags: uninsdeletevalue; Tasks: startup

[UninstallDelete]
Type: files; Name: "{app}\install-selection.seed.json"

[Run]
Filename: "{app}\WinFormsApp1.exe"; Description: "{cm:LaunchProgram,Nova Chat}"; Flags: nowait postinstall skipifsilent

[Code]
function IsFirstInstall: Boolean;
begin
  Result := not FileExists(ExpandConstant('{localappdata}\NovaChat\usersettings.json'));
end;

function BoolToJson(Value: Boolean): String;
begin
  if Value then
    Result := 'true'
  else
    Result := 'false';
end;

procedure WriteInstallSelectionManifest;
var
  FirstInstall: Boolean;
  InstallLocalRuntime: Boolean;
  InstallDefaultModel: Boolean;
  InstallKokoro: Boolean;
  InstallWhisper: Boolean;
  LaunchValue: String;
  SeedIdValue: String;
  DataDir: String;
  ManifestPath: String;
  Json: String;
begin
  FirstInstall := IsFirstInstall;
  InstallDefaultModel := WizardIsComponentSelected('localai\model');
  InstallLocalRuntime := WizardIsComponentSelected('localai') or InstallDefaultModel;
  InstallKokoro := WizardIsComponentSelected('kokoro');
  InstallWhisper := WizardIsComponentSelected('whisper');

  if FirstInstall then
    LaunchValue := BoolToJson(WizardIsTaskSelected('startup'))
  else
    LaunchValue := 'null';

  if IsAdminInstallMode then
    SeedIdValue := '"win-' + ExpandConstant('{#AppVersion}') + '-' + GetDateTimeString('yyyymmddhhnnss', '', '') + '"'
  else
    SeedIdValue := 'null';

  Json :=
    '{' + #13#10 +
    '  "version": 1,' + #13#10 +
    '  "seedId": ' + SeedIdValue + ',' + #13#10 +
    '  "isFreshInstall": ' + BoolToJson(FirstInstall) + ',' + #13#10 +
    '  "installLocalRuntime": ' + BoolToJson(InstallLocalRuntime) + ',' + #13#10 +
    '  "installDefaultModel": ' + BoolToJson(InstallDefaultModel) + ',' + #13#10 +
    '  "installKokoro": ' + BoolToJson(InstallKokoro) + ',' + #13#10 +
    '  "installWhisper": ' + BoolToJson(InstallWhisper) + ',' + #13#10 +
    '  "launchAtStartup": ' + LaunchValue + #13#10 +
    '}' + #13#10;

  if IsAdminInstallMode then
  begin
    ManifestPath := ExpandConstant('{app}\install-selection.seed.json');
  end
  else
  begin
    DataDir := ExpandConstant('{localappdata}\NovaChat');
    ForceDirectories(DataDir);
    ManifestPath := AddBackslash(DataDir) + 'install-selection.json';
  end;

  SaveStringToFile(ManifestPath, Json, False);
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    WriteInstallSelectionManifest;
  end;
end;

function PromptRemoveUserData: Boolean;
var
  Dialog: TSetupForm;
  InfoLabel: TNewStaticText;
  RemoveDataCheckBox: TNewCheckBox;
  OkButton: TNewButton;
begin
  Result := False;
  Dialog := CreateCustomForm(ScaleX(420), ScaleY(145), False, True);
  try
    Dialog.Caption := 'Uninstall Nova Chat';

    InfoLabel := TNewStaticText.Create(Dialog);
    InfoLabel.Parent := Dialog;
    InfoLabel.Left := ScaleX(18);
    InfoLabel.Top := ScaleY(16);
    InfoLabel.Width := Dialog.ClientWidth - ScaleX(36);
    InfoLabel.AutoSize := True;
    InfoLabel.WordWrap := True;
    InfoLabel.Caption :=
      'Nova Chat has been removed. Your local chats, settings, and downloaded AI models in AppData were kept by default.';

    RemoveDataCheckBox := TNewCheckBox.Create(Dialog);
    RemoveDataCheckBox.Parent := Dialog;
    RemoveDataCheckBox.Left := ScaleX(18);
    RemoveDataCheckBox.Top := InfoLabel.Top + InfoLabel.Height + ScaleY(14);
    RemoveDataCheckBox.Width := Dialog.ClientWidth - ScaleX(36);
    RemoveDataCheckBox.Height := ScaleY(24);
    RemoveDataCheckBox.Caption := 'Also remove local chats, settings, and downloaded AI models';
    RemoveDataCheckBox.Checked := False;

    OkButton := TNewButton.Create(Dialog);
    OkButton.Parent := Dialog;
    OkButton.Width := Dialog.CalculateButtonWidth(['OK']);
    OkButton.Left := Dialog.ClientWidth - OkButton.Width - ScaleX(18);
    OkButton.Top := RemoveDataCheckBox.Top + RemoveDataCheckBox.Height + ScaleY(16);
    OkButton.Height := ScaleY(26);
    OkButton.Caption := 'OK';
    OkButton.ModalResult := mrOk;
    OkButton.Default := True;

    Dialog.ClientHeight := OkButton.Top + OkButton.Height + ScaleY(16);
    Dialog.FlipAndCenterIfNeeded(True, UninstallProgressForm, False);

    Result := (Dialog.ShowModal = mrOk) and RemoveDataCheckBox.Checked;
  finally
    Dialog.Free;
  end;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  UserDataDir: String;
begin
  if CurUninstallStep = usUninstall then
  begin
    RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'NovaChat');
    RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run', 'NovaChat');
  end
  else if CurUninstallStep = usPostUninstall then
  begin
    UserDataDir := ExpandConstant('{localappdata}\NovaChat');
    if (not UninstallSilent) and DirExists(UserDataDir) then
    begin
      if PromptRemoveUserData then
      begin
        DelTree(UserDataDir, True, True, True);
      end;
    end;
  end;
end;
