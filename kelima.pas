unit kelima;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, DBCtrls;

type
  TForm5 = class(TForm)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    LabelTitle: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ShowNilai(AUser, ARole: string);
  end;

var
  Form5: TForm5;

implementation

uses Unit6;

{$R *.dfm}

procedure TForm5.ShowNilai(AUser, ARole: string);
begin
  With DataModule6.zqNilai do
  begin
    Close;
    SQL.Clear;
    if ARole = 'praktikan' then
    begin
       // Use username as NIM for simplicity, assuming user table syncs or just plain username
       SQL.Add('SELECT * FROM nilai_modul WHERE nim = :nim');
       Params.ParamByName('nim').AsString := AUser;
       DBNavigator1.Visible := False; // Read only
    end
    else
    begin
       SQL.Add('SELECT * FROM nilai_modul');
       DBNavigator1.Visible := True;
    end;
    Open;
  end;
  Show;
end;

procedure TForm5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DataModule6.zqNilai.Close;
end;

end.
