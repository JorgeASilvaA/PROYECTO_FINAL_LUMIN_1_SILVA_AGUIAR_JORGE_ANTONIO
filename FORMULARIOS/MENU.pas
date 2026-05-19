unit MENU;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Imaging.pngimage, Vcl.ExtCtrls,
  Winapi.ShellAPI, Vcl.WinXCtrls;

const
  NIVELES_BATERIA: array[0..8] of Byte = (
    $FF,  // 11111111 = 100%
    $FE,  // 11111110 =  87%
    $FC,  // 11111100 =  75%
    $F8,  // 11111000 =  62%
    $F0,  // 11110000 =  50%
    $E0,  // 11100000 =  37%
    $C0,  // 11000000 =  25%
    $80,  // 10000000 =  12%
    $00   // 00000000 =   0%
  );

type
  Tmenu2 = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Image2: TImage;
    IMA: TImage;
    btnSalir: TSpeedButton;
    btnAcercaDE: TSpeedButton;
    Panel3: TPanel;
    Image1: TImage;
    Panel4: TPanel;
    Label1: TLabel;  // usuarios
    SpeedButton2: TSpeedButton;  // robot
    SpeedButton3: TSpeedButton;  // trailer
    SpeedButton4: TSpeedButton;  // analizar
    SpeedButton5: TSpeedButton;  // entrevista
    SpeedButton6: TSpeedButton;  // impresora
    SpeedButton7: TSpeedButton;  // extra
    ToggleSwitch1: TToggleSwitch;
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure SpeedButton5Click(Sender: TObject);
    procedure SpeedButton6Click(Sender: TObject);
    procedure SpeedButton7Click(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure btnAcercaDEClick(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure ToggleSwitch1Click(Sender: TObject);
  private
    FBateria: Double;
    procedure ConsumirBateria(Modulo: Integer);
    procedure ActualizarLabel;
    procedure GuardarBateria;
  public
  end;

var
  menu2: Tmenu2;

implementation

{$R *.dfm}

uses
  PANTALLA_PRINCIPAL, TRAILER_1, usuarios2, ENTREVISTA,ACERCADE;

// -------------------------------------------------------
// GUARDAR NIVEL BATERIA EN Bateria.txt
// El ASM del kit lee este archivo y actualiza LEDs y LCD
// -------------------------------------------------------
procedure Tmenu2.GuardarBateria;
var
  F    : TextFile;
  Nivel: Integer;
begin
  Nivel := 8 - Round((FBateria / 100.0) * 8);
  if Nivel < 0 then Nivel := 0;
  if Nivel > 8 then Nivel := 8;

  AssignFile(F, RUTA_BATERIA);
  try
    Rewrite(F);
    WriteLn(F, 'REGISTRO DE BATERIA - LUMINES');
    WriteLn(F, '==============================');
    WriteLn(F, 'PORCENTAJE=' + FormatFloat('0.00', FBateria));
    WriteLn(F, 'NIVEL='      + IntToStr(Nivel));
    WriteLn(F, 'PATRON='     + IntToStr(Integer(NIVELES_BATERIA[Nivel])));
  finally
    CloseFile(F);
  end;
end;

// -------------------------------------------------------
// ACTUALIZAR LABEL + ARCHIVO
// -------------------------------------------------------
procedure Tmenu2.ActualizarLabel;
begin
  Label1.Caption := 'Batería: ' + FormatFloat('0.00', FBateria) + '%';

  if FBateria > 50.0 then
    Label1.Font.Color := clLime
  else if FBateria > 20.0 then
    Label1.Font.Color := clYellow
  else
    Label1.Font.Color := clRed;

  GuardarBateria;
end;

// -------------------------------------------------------
// CONSUMO CON COPROCESADOR MATEMÁTICO (FPU)
// FADD, FSUB, FMUL, FDIV, FSQRT, FABS, FSCALE, FCHS
// -------------------------------------------------------
procedure Tmenu2.ConsumirBateria(Modulo: Integer);
var
  Consumo  : Double;
  Resultado: Double;
  ModuloD  : Double;
  AhorroPct: Double;
begin
  ModuloD   := Modulo;
  AhorroPct := 0.5;

  asm
    FLDZ

    // FADD: base consumo = modulo + 0.5
    FLD     ModuloD
    FADD    AhorroPct
    FSTP    Consumo

    // FMUL: escalar = consumo * modulo
    FLD     Consumo
    FLD     ModuloD
    FMUL    ST(0), ST(1)
    FSTP    Resultado
    FSTP    ST(0)

    // FDIV: normalizar dividiendo entre 8
    FLD     Resultado
    FLD1
    FADD    ST(0), ST(0)
    FADD    ST(0), ST(0)
    FADD    ST(0), ST(0)
    FDIV    ST(1), ST(0)
    FSTP    ST(0)
    FSTP    Resultado

    // FSQRT: suavizar resultado
    FLD     Resultado
    FSQRT
    FSTP    Consumo

    // FABS: valor absoluto
    FLD     Consumo
    FABS
    FSTP    Consumo

    // FSCALE: ajuste de escala
    FLD     Consumo
    FLDL2E
    FSCALE
    FSTP    Consumo
    FSTP    ST(0)
  end;

  // FCHS: si modo ahorro ON reducir 50%
  if ToggleSwitch1.State = tssOn then
  begin
    asm
      FLD     Consumo
      FCHS
      FABS
      FLD1
      FADD    ST(0), ST(0)
      FDIV    ST(1), ST(0)
      FSTP    ST(0)
      FSTP    Consumo
    end;
  end;

  FBateria := FBateria - Consumo;
  if FBateria < 0.0 then
    FBateria := 0.0;

  ActualizarLabel;

  if FBateria < 20.0 then
    ShowMessage('⚠ Batería baja: ' + FormatFloat('0.00', FBateria) + '%');
end;

// -------------------------------------------------------
// INICIALIZAR
// -------------------------------------------------------
procedure Tmenu2.FormCreate(Sender: TObject);
begin
  FBateria := 100.0;
  ActualizarLabel;
end;

// -------------------------------------------------------
// SALIR
// -------------------------------------------------------
procedure Tmenu2.btnSalirClick(Sender: TObject);
begin
  inicioSeccion.txtUsuario.Clear;
  inicioSeccion.txtContraseña.Clear;
  inicioSeccion.Show;
  Self.Hide;
end;

// -------------------------------------------------------
// ACERCA DE
// -------------------------------------------------------
procedure Tmenu2.btnAcercaDEClick(Sender: TObject);
begin
Self.Hide;
  Acerca_de.Show;
end;

procedure Tmenu2.Label1Click(Sender: TObject);
begin
end;

// -------------------------------------------------------
// TOGGLE AHORRO
// -------------------------------------------------------
procedure Tmenu2.ToggleSwitch1Click(Sender: TObject);
begin
  if ToggleSwitch1.State = tssOn then
    ShowMessage('>> Modo ahorro de batería ACTIVADO')
  else
    ShowMessage('>> Modo ahorro de batería DESACTIVADO');
end;

// -------------------------------------------------------
// USUARIOS
// -------------------------------------------------------
procedure Tmenu2.SpeedButton1Click(Sender: TObject);
begin
  ConsumirBateria(1);
  Self.Hide;
  FormUsuarios1.Show;
end;

// -------------------------------------------------------
// ROBOT
// -------------------------------------------------------
procedure Tmenu2.SpeedButton2Click(Sender: TObject);
begin
  ConsumirBateria(2);
  ShowMessage(
    '[ ROBOT ]' + #13#10 +
    'Este módulo pertenece a otro integrante del equipo.' + #13#10 +
    'Pendiente de integración.'
  );
end;

// -------------------------------------------------------
// TRAILER
// -------------------------------------------------------
procedure Tmenu2.SpeedButton3Click(Sender: TObject);
var
  SEI: TShellExecuteInfo;
begin
  ConsumirBateria(3);
  FillChar(SEI, SizeOf(SEI), 0);
  SEI.cbSize := SizeOf(SEI);
  SEI.fMask  := SEE_MASK_NOCLOSEPROCESS;
  SEI.lpVerb := 'open';
  SEI.lpFile := 'C:\Archivos de programa\VideoLAN\VLC\vlc.exe';
  SEI.lpParameters := '"C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\IMAGENES\trailer.mp4"';
  SEI.nShow  := SW_SHOWNORMAL;

  if not ShellExecuteEx(@SEI) then
    ShowMessage('Error al abrir VLC: ' + SysErrorMessage(GetLastError))
  else
  begin
    Self.Hide;
    trailer := Ttrailer.Create(Application);
    trailer.Show;
  end;
end;

// -------------------------------------------------------
// ANALIZAR
// -------------------------------------------------------
procedure Tmenu2.SpeedButton4Click(Sender: TObject);
begin
  ConsumirBateria(4);
  ShowMessage(
    '[ ANALIZAR ]' + #13#10 +
    'Este módulo pertenece a otro integrante del equipo.' + #13#10 +
    'Pendiente de integración.'
  );
end;

// -------------------------------------------------------
// ENTREVISTA
// -------------------------------------------------------
procedure Tmenu2.SpeedButton5Click(Sender: TObject);
begin
  ConsumirBateria(5);
  Self.Hide;
  Entrevista1.Show;
end;

// -------------------------------------------------------
// IMPRESORA
// -------------------------------------------------------
procedure Tmenu2.SpeedButton6Click(Sender: TObject);
begin
  ConsumirBateria(6);
  ShowMessage(
    '[ IMPRESORA ]' + #13#10 +
    'Este módulo pertenece a otro integrante del equipo.' + #13#10 +
    'Pendiente de integración.'
  );
end;

// -------------------------------------------------------
// EXTRA
// -------------------------------------------------------
procedure Tmenu2.SpeedButton7Click(Sender: TObject);
begin
  ConsumirBateria(7);
  ShowMessage('Módulo extra — pendiente de implementar.');
end;

end.
