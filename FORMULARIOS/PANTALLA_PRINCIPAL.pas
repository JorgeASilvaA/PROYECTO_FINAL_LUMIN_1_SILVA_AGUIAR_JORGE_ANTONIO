unit PANTALLA_PRINCIPAL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Vcl.Buttons, Vcl.StdCtrls;

const
  RUTA_CARPETA  = 'C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\ASM\';
  RUTA_ARCHIVO  = 'C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\ASM\Usuarios.txt';
  RUTA_BATERIA  = 'C:\Users\Jorge_Silva\Desktop\PROYECTO FINAL UNIDAD 4- INDIVIDUAL\ASM\Bateria.txt';
  TAM_CAMPO     = 12;
  MAX_INTENTOS  = 3;

type
  TinicioSeccion = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Image2: TImage;
    IMA: TImage;
    Image1: TImage;
    btnlogin: TSpeedButton;
    btnRegistrar: TSpeedButton;
    btnSalir: TSpeedButton;
    Label1: TLabel;
    Label2: TLabel;
    txtUsuario: TEdit;
    txtContraseña: TEdit;
    CrearArchivos: TSpeedButton;
    procedure btnloginClick(Sender: TObject);
    procedure btnRegistrarClick(Sender: TObject);
    procedure btnSalirClick(Sender: TObject);
    procedure CrearArchivosClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FIntentos: Integer;
    function  PadOrTrim(const S: string): string;
    function  ValidarCredenciales(const Usuario, Pass: string): Boolean;
    procedure RegistrarUsuario(const Usuario, Pass: string);
  public
  end;

var
  inicioSeccion: TinicioSeccion;

implementation

{$R *.dfm}
uses
  MENU;

function TinicioSeccion.PadOrTrim(const S: string): string;
begin
  Result := S;
  if Length(Result) > TAM_CAMPO then
    SetLength(Result, TAM_CAMPO)
  else
    while Length(Result) < TAM_CAMPO do
      Result := Result + ' ';
end;

function TinicioSeccion.ValidarCredenciales(const Usuario, Pass: string): Boolean;
var
  F        : TextFile;
  Linea    : string;
  FileUser : string;
  FilePass : string;
  PadUser  : string;
  PadPass  : string;
begin
  Result  := False;
  PadUser := PadOrTrim(Usuario);
  PadPass := PadOrTrim(Pass);

  if not FileExists(RUTA_ARCHIVO) then
  begin
    ShowMessage('!! Error: no se encontró el archivo de usuarios.');
    Exit;
  end;

  AssignFile(F, RUTA_ARCHIVO);
  try
    Reset(F);
    while not Eof(F) do
    begin
      ReadLn(F, Linea);
      if Length(Linea) < 25 then Continue;
      FileUser := Copy(Linea, 1,  TAM_CAMPO);
      FilePass := Copy(Linea, 14, TAM_CAMPO);
      if (FileUser = PadUser) and (FilePass = PadPass) then
      begin
        Result := True;
        Break;
      end;
    end;
  finally
    CloseFile(F);
  end;
end;

procedure TinicioSeccion.RegistrarUsuario(const Usuario, Pass: string);
var
  F: TextFile;
begin
  AssignFile(F, RUTA_ARCHIVO);
  try
    if FileExists(RUTA_ARCHIVO) then
      Append(F)
    else
      Rewrite(F);
    WriteLn(F, PadOrTrim(Usuario) + '|' + PadOrTrim(Pass));
  finally
    CloseFile(F);
  end;
end;

procedure TinicioSeccion.FormCreate(Sender: TObject);
begin
  FIntentos := 0;
  txtContraseña.PasswordChar := '*';
end;

// -------------------------------------------------------
// BOTÓN LOGIN
// -------------------------------------------------------
procedure TinicioSeccion.btnloginClick(Sender: TObject);
begin
  if (Trim(txtUsuario.Text) = '') or (Trim(txtContraseña.Text) = '') then
  begin
    ShowMessage('!! Completa todos los campos.');
    Exit;
  end;

  if ValidarCredenciales(txtUsuario.Text, txtContraseña.Text) then
  begin
    FIntentos := 0;
    menu2 := Tmenu2.Create(Application);
    Self.Hide;
    menu2.Show;
  end
  else
  begin
    Inc(FIntentos);
    case FIntentos of
      1: ShowMessage('!! Intento 1 de 3 fallido.');
      2: ShowMessage('!! Intento 2 de 3 fallido.');
    else
      ShowMessage('!! Acceso bloqueado. 3/3 intentos agotados.');
      Application.Terminate;
    end;
  end;
end;

// -------------------------------------------------------
// BOTÓN REGISTRO
// -------------------------------------------------------
procedure TinicioSeccion.btnRegistrarClick(Sender: TObject);
begin
  if (Trim(txtUsuario.Text) = '') or (Trim(txtContraseña.Text) = '') then
  begin
    ShowMessage('!! Completa todos los campos.');
    Exit;
  end;
  RegistrarUsuario(txtUsuario.Text, txtContraseña.Text);
  ShowMessage('>> Registro exitoso.');
  txtUsuario.Clear;
  txtContraseña.Clear;
end;

// -------------------------------------------------------
// BOTÓN SALIR
// -------------------------------------------------------
procedure TinicioSeccion.btnSalirClick(Sender: TObject);
begin
  Application.Terminate;
end;

// -------------------------------------------------------
// BOTÓN CREAR ARCHIVOS
// Crea la carpeta LUMEN-01 + Usuarios.txt + Bateria.txt
// -------------------------------------------------------
procedure TinicioSeccion.CrearArchivosClick(Sender: TObject);
var
  F       : TextFile;
  Creados : string;
begin
  Creados := '';

  // 1. Crear carpeta si no existe
  if not DirectoryExists(RUTA_CARPETA) then
  begin
    if ForceDirectories(RUTA_CARPETA) then
      Creados := Creados + '+ Carpeta LUMEN-01 creada' + #13#10
    else
    begin
      ShowMessage('!! Error al crear la carpeta LUMEN-01.');
      Exit;
    end;
  end
  else
    Creados := Creados + '= Carpeta LUMEN-01 ya existe' + #13#10;

  // 2. Crear Usuarios.txt si no existe
  if not FileExists(RUTA_ARCHIVO) then
  begin
    AssignFile(F, RUTA_ARCHIVO);
    try
      Rewrite(F);
      Creados := Creados + '+ Usuarios.txt creado' + #13#10;
    finally
      CloseFile(F);
    end;
  end
  else
    Creados := Creados + '= Usuarios.txt ya existe' + #13#10;

  // 3. Crear Bateria.txt si no existe
  if not FileExists(RUTA_BATERIA) then
  begin
    AssignFile(F, RUTA_BATERIA);
    try
      Rewrite(F);
      // encabezado inicial
      WriteLn(F, 'REGISTRO DE BATERIA - LUMINES');
      WriteLn(F, '==============================');
      Creados := Creados + '+ Bateria.txt creado' + #13#10;
    finally
      CloseFile(F);
    end;
  end
  else
    Creados := Creados + '= Bateria.txt ya existe' + #13#10;

  ShowMessage('>> Resultado:' + #13#10 + Creados);
end;

end.
