unit ACERCADE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls;

type
  TAcerca_de = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Image2: TImage;
    IMA: TImage;
    btnVolver: TSpeedButton;
    Panel3: TPanel;
    Image1: TImage;
    Label1: TLabel;
    Panel4: TPanel;
    Image3: TImage;
    procedure btnVolverClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Acerca_de: TAcerca_de;

implementation

{$R *.dfm}

uses
  MENU;  // aquí abajo para evitar referencia circular

procedure TAcerca_de.btnVolverClick(Sender: TObject);
begin
  menu2.Show;
  Self.Hide;       // oculta este formulario
end;

end.

end.
