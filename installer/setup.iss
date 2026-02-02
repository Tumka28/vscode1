; Multi-Agent Chat Extension Installer
; Inno Setup Script

#define MyAppName "Multi-Agent Chat for VS Code"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Your Name"
#define MyAppURL "https://github.com/yourusername/vscode-multi-agent-chat"
#define MyAppExeName "code"
#define ExtensionFile "vscode-multi-agent-chat-1.0.0.vsix"

[Setup]
; Installer Metadata
AppId={{A1B2C3D4-E5F6-7890-ABCD-EF1234567890}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
LicenseFile=..\LICENSE
InfoBeforeFile=installer-info.txt
OutputDir=..\dist
OutputBaseFilename=MultiAgentChat-Setup-{#MyAppVersion}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
SetupIconFile=..\images\icon.ico
UninstallDisplayIcon={app}\icon.ico
PrivilegesRequired=lowest

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Files]
; Extension VSIX file
Source: "..\{#ExtensionFile}"; DestDir: "{tmp}"; Flags: ignoreversion deleteafterinstall
; Documentation
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\INSTALLATION.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\WEB_COMPATIBILITY.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\CHANGELOG.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
; Icon
Source: "..\images\icon.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "https://github.com/yourusername/vscode-multi-agent-chat"
Name: "{group}\Documentation"; Filename: "{app}\README.md"
Name: "{group}\Uninstall {#MyAppName}"; Filename: "{uninstallexe}"

[Run]
; Check if VS Code is installed and install extension
Filename: "code"; Parameters: "--install-extension ""{tmp}\{#ExtensionFile}"""; StatusMsg: "Installing extension to VS Code..."; Flags: runhidden waituntilterminated; Check: VSCodeInstalled

[Code]
var
  OllamaPage: TInputOptionWizardPage;
  VSCodePath: String;

// Check if VS Code is installed
function VSCodeInstalled: Boolean;
var
  ResultCode: Integer;
begin
  Result := Exec('cmd.exe', '/C code --version', '', SW_HIDE, ewWaitUntilTerminated, ResultCode) and (ResultCode = 0);
  if not Result then
  begin
    MsgBox('VS Code is not found in your PATH.' + #13#10 +
           'Please install VS Code first or add it to your PATH.' + #13#10#13#10 +
           'You can manually install the extension later using:' + #13#10 +
           'code --install-extension ' + ExpandConstant('{tmp}\{#ExtensionFile}'),
           mbInformation, MB_OK);
  end;
end;

// Custom wizard page for Ollama setup
procedure InitializeWizard;
begin
  OllamaPage := CreateInputOptionPage(wpSelectTasks,
    'AI Provider Setup', 'Choose your AI provider',
    'Multi-Agent Chat supports multiple AI providers. Select your preference:',
    False, False);

  OllamaPage.Add('I will use Ollama (100% local, free)');
  OllamaPage.Add('I will use OpenAI API (requires API key)');
  OllamaPage.Add('I will configure later');

  OllamaPage.SelectedValueIndex := 0;
end;

// Show post-installation instructions
procedure CurStepChanged(CurStep: TSetupStep);
var
  ResultCode: Integer;
begin
  if CurStep = ssPostInstall then
  begin
    case OllamaPage.SelectedValueIndex of
      0: begin
        // Ollama selected
        if MsgBox('Would you like to open the Ollama download page?', mbConfirmation, MB_YESNO) = IDYES then
          ShellExec('open', 'https://ollama.ai/download', '', '', SW_SHOW, ewNoWait, ResultCode);
      end;
      1: begin
        // OpenAI selected
        if MsgBox('Would you like to open the OpenAI API keys page?', mbConfirmation, MB_YESNO) = IDYES then
          ShellExec('open', 'https://platform.openai.com/api-keys', '', '', SW_SHOW, ewNoWait, ResultCode);
      end;
    end;
  end;
end;

// Display completion message
procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpFinished then
  begin
    WizardForm.FinishedLabel.Caption :=
      'Multi-Agent Chat has been successfully installed!' + #13#10#13#10 +
      'To start using the extension:' + #13#10 +
      '1. Open VS Code' + #13#10 +
      '2. Click the robot icon (🤖) in the Activity Bar' + #13#10 +
      '3. Configure your AI provider in Settings' + #13#10 +
      '4. Start chatting!' + #13#10#13#10 +
      'For detailed instructions, see the documentation in:' + #13#10 +
      ExpandConstant('{app}');
  end;
end;

[UninstallRun]
; Uninstall extension from VS Code
Filename: "code"; Parameters: "--uninstall-extension vscode-multi-agent-chat"; Flags: runhidden waituntilterminated; Check: VSCodeInstalled

[UninstallDelete]
Type: filesandordirs; Name: "{app}"
