unit usuarios2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TFormUsuarios1 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Image2: TImage;
    IMA: TImage;
    btnVolver: TSpeedButton;
    Panel3: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Panel4: TPanel;
    Memo1: TMemo;
    procedure FormShow(Sender: TObject);
    procedure btnVolverClick(Sender: TObject);
  private
  public
  end;

var
  FormUsuarios1: TFormUsuarios1;

implementation

{$R *.dfm}

uses
  MENU, PANTALLA_PRINCIPAL;

// -------------------------------------------------------
// AL MOSTRAR: cargar usuarios desde archivo
// -------------------------------------------------------
procedure TFormUsuarios1.FormShow(Sender: TObject);
begin
  Memo1.ReadOnly := True;
  Memo1.ScrollBars := ssVertical;
  Memo1.Lines.Clear;
  if FileExists(RUTA_ARCHIVO) then
    Memo1.Lines.LoadFromFile(RUTA_ARCHIVO)
  else
    Memo1.Lines.Text := '(No hay usuarios registrados)';
end;

// -------------------------------------------------------
// VOLVER AL MENÚ
// -------------------------------------------------------
procedure TFormUsuarios1.btnVolverClick(Sender: TObject);  // <- corregido
begin
  menu2.Show;
  Self.Hide;
end;

end.
