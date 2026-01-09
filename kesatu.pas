unit kesatu;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ExtCtrls;

type
  TForm1 = class(TForm)
    MainMenu1: TMainMenu;
    MenuFile: TMenuItem;
    MenuLogout: TMenuItem;
    MenuExit: TMenuItem;
    MenuDataMaster: TMenuItem;
    MenuMahasiswa: TMenuItem;
    MenuAsisten: TMenuItem;
    MenuMataKuliah: TMenuItem;
    MenuTransaksi: TMenuItem;
    MenuPendaftaran: TMenuItem;
    MenuPembayaran: TMenuItem;
    MenuLaporan: TMenuItem;
    MenuNilai: TMenuItem;
    LabelUser: TLabel;
    LabelRole: TLabel;
    procedure MenuLogoutClick(Sender: TObject);
    procedure MenuExitClick(Sender: TObject);
    procedure MenuMahasiswaClick(Sender: TObject);
    procedure MenuAsistenClick(Sender: TObject);
    procedure MenuMataKuliahClick(Sender: TObject);
    procedure MenuPendaftaranClick(Sender: TObject);
    procedure MenuPembayaranClick(Sender: TObject);
    procedure MenuNilaiClick(Sender: TObject);
  private
    { Private declarations }
    FCurrentUser: string;
    FRole: string;
  public
    { Public declarations }
    procedure SetRole(ARole, AUser: string);
  end;

var
  Form1: TForm1;

implementation

uses kedua, ketiga, keempat, kelima, Unit6;

{$R *.dfm}

procedure TForm1.SetRole(ARole, AUser: string);
begin
  FRole := ARole;
  FCurrentUser := AUser;
  LabelUser.Caption := 'User: ' + AUser;
  LabelRole.Caption := 'Role: ' + ARole;

  // Reset Visibility
  MenuDataMaster.Visible := False;
  MenuTransaksi.Visible := False;
  MenuLaporan.Visible := False;

  if ARole = 'admin' then
  begin
    MenuDataMaster.Visible := True;
    MenuTransaksi.Visible := True;
    MenuLaporan.Visible := True;
  end
  else if ARole = 'asisten' then
  begin
    MenuDataMaster.Visible := False; // Asisten doesn't manage master data like User/Mata Kuliah usually
    MenuMataKuliah.Visible := True;  // Maybe allow viewing Mata Kuliah
    MenuTransaksi.Visible := False;  // Asisten doesn't do pendaftaran/pembayaran
    MenuLaporan.Visible := True;     // Access to Nilai is key for Asisten
    MenuNilai.Caption := 'Input Nilai';
  end
  else if ARole = 'praktikan' then
  begin
    MenuDataMaster.Visible := False;
    MenuTransaksi.Visible := True;
    MenuPendaftaran.Visible := True;
    MenuPembayaran.Visible := True;
    MenuLaporan.Visible := True;
    MenuNilai.Caption := 'Lihat Nilai';
  end;
end;

procedure TForm1.MenuLogoutClick(Sender: TObject);
begin
  Hide;
  Form2.Show;
  Form2.edtUsername.Clear;
  Form2.edtPassword.Clear;
end;

procedure TForm1.MenuExitClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TForm1.MenuMahasiswaClick(Sender: TObject);
begin
  Form3.ShowData('mahasiswa');
  Form3.Show;
end;

procedure TForm1.MenuAsistenClick(Sender: TObject);
begin
  Form3.ShowData('asisten');
  Form3.Show;
end;

procedure TForm1.MenuMataKuliahClick(Sender: TObject);
begin
  Form3.ShowData('matakuliah');
  Form3.Show;
end;

procedure TForm1.MenuPendaftaranClick(Sender: TObject);
begin
  Form4.ShowTransaction('pendaftaran', FCurrentUser);
  Form4.Show;
end;

procedure TForm1.MenuPembayaranClick(Sender: TObject);
begin
  Form4.ShowTransaction('pembayaran', FCurrentUser);
  Form4.Show;
end;

procedure TForm1.MenuNilaiClick(Sender: TObject);
begin
  Form5.ShowNilai(FCurrentUser, FRole);
  Form5.Show;
end;

end.
