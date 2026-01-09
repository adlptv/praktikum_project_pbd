unit kedua;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Buttons;

type
  TForm2 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    edtUsername: TEdit;
    edtPassword: TEdit;
    btnLogin: TBitBtn;
    btnExit: TBitBtn;
    Label3: TLabel;
    procedure btnLoginClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

uses Unit6, kesatu;

{$R *.dfm}

procedure TForm2.btnLoginClick(Sender: TObject);
var
  role: string;
begin
  if (edtUsername.Text = '') or (edtPassword.Text = '') then
  begin
    ShowMessage('Username dan Password harus diisi!');
    Exit;
  end;

  with DataModule6.zqLogin do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM user WHERE username = :user AND password = :pass AND status = ''active''');
    Params.ParamByName('user').AsString := edtUsername.Text;
    Params.ParamByName('pass').AsString := edtPassword.Text;
    Open;

    if not IsEmpty then
    begin
      role := FieldByName('role').AsString;
      ShowMessage('Login Berhasil! Role: ' + role);
      Form1.SetRole(role, edtUsername.Text); // Pass role to Main Menu
      Form1.Show;
      Form2.Hide;
    end
    else
    begin
      ShowMessage('Username atau Password salah!');
    end;
  end;
end;

procedure TForm2.btnExitClick(Sender: TObject);
begin
  Application.Terminate;
end;

end.
