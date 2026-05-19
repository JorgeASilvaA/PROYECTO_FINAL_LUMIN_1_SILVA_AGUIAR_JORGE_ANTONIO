unit ENTREVISTA;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TEntrevista1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Image2: TImage;
    IMA: TImage;
    btnVolver: TSpeedButton;
    Panel3: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Panel4: TPanel;
    procedure btnVolverClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
  public
  end;

var
  Entrevista1: TEntrevista1;

implementation

{$R *.dfm}

uses
  MENU;

// -------------------------------------------------------
// AL MOSTRAR: lanzar el audio con CreateProcess
// -------------------------------------------------------
procedure TEntrevista1.FormShow(Sender: TObject);
var
  SI  : TStartupInfo;
  PI  : TProcessInformation;
  Cmd : string;
  Err : DWORD;
  CmdBuf : array[0..512] of Char;  // <- agregar esto
begin
  Cmd := '"C:\Archivos de programa\VideoLAN\VLC\vlc.exe" ' +
         '"C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\IMAGENES\Entrevista (1).aac"';

  StrPCopy(CmdBuf, Cmd);  // <- copiar a buffer mutable

  ZeroMemory(@SI, SizeOf(SI));
  SI.cb := SizeOf(SI);
  ZeroMemory(@PI, SizeOf(PI));

  if not CreateProcess(
    nil,
    CmdBuf,   // <- usar CmdBuf en lugar de PChar(Cmd)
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
    ShowMessage('!! Error: ' + IntToStr(Err) + #13#10 + SysErrorMessage(Err));
  end
  else
  begin
    ShowMessage('>> Entrevista iniciada correctamente');
    CloseHandle(PI.hProcess);
    CloseHandle(PI.hThread);
  end;
end;

// -------------------------------------------------------
// VOLVER AL MENÚ
// -------------------------------------------------------
procedure TEntrevista1.btnVolverClick(Sender: TObject);
begin
  menu2.Show;
  Self.Hide;
end;

end.

implementation

{$R *.dfm}

procedure TEntrevista1.btnVolverClick(Sender: TObject);
begin

end;

end.
