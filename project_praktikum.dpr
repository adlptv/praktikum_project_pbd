program project_praktikum;

uses
  Forms,
  kesatu in 'kesatu.pas' {Form1},
  kedua in 'kedua.pas' {Form2},
  ketiga in 'ketiga.pas' {Form3},
  keempat in 'keempat.pas' {Form4},
  kelima in 'kelima.pas' {Form5},
  Unit6 in 'Unit6.pas' {DataModule6: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDataModule6, DataModule6);
  Application.CreateForm(TForm2, Form2); // Login Form
  Application.CreateForm(TForm1, Form1); // Main Menu
  Application.CreateForm(TForm3, Form3);
  Application.CreateForm(TForm4, Form4);
  Application.CreateForm(TForm5, Form5);
  Application.Run;
end.
