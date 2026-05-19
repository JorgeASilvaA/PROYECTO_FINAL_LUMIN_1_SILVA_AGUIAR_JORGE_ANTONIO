program PROYECTO_FINAL;

uses
  Vcl.Forms,
  PANTALLA_PRINCIPAL in 'PANTALLA_PRINCIPAL.pas' {inicioSeccion},
  ACERCADE in 'ACERCADE.pas' {Acerca_de},
  MENU in 'MENU.pas' {menu2},
  TRAILER_1 in 'TRAILER_1.pas' {trailer},
  ENTREVISTA in 'ENTREVISTA.pas' {Entrevista1},
  Usuarios in 'Usuarios.pas' {TFormUsuarios},
  usuarios2 in 'usuarios2.pas' {FormUsuarios1};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TinicioSeccion, inicioSeccion);
  Application.CreateForm(TAcerca_de, Acerca_de);
  Application.CreateForm(Tmenu2, menu2);
  Application.CreateForm(Ttrailer, trailer);
  Application.CreateForm(TEntrevista1, Entrevista1);
  Application.CreateForm(TFormUsuarios1, FormUsuarios1);
  Application.CreateForm(TFormUsuarios, FormUsuarios);
  Application.Run;
end.
