unit TRAILER_1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils,
  System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  Ttrailer = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Image2: TImage;
    IMA: TImage;
    btnVolver: TSpeedButton;
    Panel3: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Panel4: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure btnVolverClick(Sender: TObject);
  private
  public
  end;

var
  trailer: Ttrailer;

implementation

{$R *.dfm}

uses
  MENU;

procedure Ttrailer.FormCreate(Sender: TObject);
var
  SI  : TStartupInfo;
  PI  : TProcessInformation;
  Cmd : string;
  Err : DWORD;
begin
  Cmd := '"C:\Archivos de programa\VideoLAN\VLC\vlc.exe" ' +
         '"C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\IMAGENES\trailer.mp4"';

  ShowMessage('Comando a ejecutar:' + #13#10 + Cmd);

  ZeroMemory(@SI, SizeOf(SI));
  SI.cb := SizeOf(SI);
  ZeroMemory(@PI, SizeOf(PI));

  if not CreateProcess(
    nil,
    PChar(Cmd),
    nil,
    nil,
    False,
    0,
    nil,
    nil,
    SI,
    PI
  ) then
  begin
    Err := GetLastError;
    ShowMessage(
      '!! Error código: ' + IntToStr(Err) + #13#10 +
      SysErrorMessage(Err)
    );
  end
  else
  begin
    ShowMessage('>> VLC lanzado correctamente');
    CloseHandle(PI.hProcess);
    CloseHandle(PI.hThread);
  end;
end;

procedure Ttrailer.btnVolverClick(Sender: TObject);
begin
  menu2.Show;
  Self.Close;
end;

end.
