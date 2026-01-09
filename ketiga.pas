unit ketiga;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, StdCtrls, ExtCtrls, DBCtrls;

type
  TForm3 = class(TForm)
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    Panel1: TPanel;
    LabelTitle: TLabel;
    ButtonClose: TButton;
    procedure ButtonCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FTableType: string;
  public
    { Public declarations }
    procedure ShowData(ATable: string);
  end;

var
  Form3: TForm3;

implementation

uses Unit6;

{$R *.dfm}

procedure TForm3.ShowData(ATable: string);
begin
  FTableType := ATable;
  if ATable = 'mahasiswa' then
  begin
    LabelTitle.Caption := 'Data Mahasiswa';
    DBGrid1.DataSource := DataModule6.dsMahasiswa;
    DBNavigator1.DataSource := DataModule6.dsMahasiswa;
    DataModule6.zqMahasiswa.Open;
  end
  else if ATable = 'asisten' then
  begin
    LabelTitle.Caption := 'Data Asisten';
    DBGrid1.DataSource := DataModule6.dsAsisten;
    DBNavigator1.DataSource := DataModule6.dsAsisten;
    DataModule6.zqAsisten.Open;
  end
  else if ATable = 'matakuliah' then
  begin
    LabelTitle.Caption := 'Data Mata Kuliah';
    DBGrid1.DataSource := DataModule6.dsMataKuliah;
    DBNavigator1.DataSource := DataModule6.dsMataKuliah;
    DataModule6.zqMataKuliah.Open;
  end;
end;

procedure TForm3.ButtonCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TForm3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FTableType = 'mahasiswa' then DataModule6.zqMahasiswa.Close
  else if FTableType = 'asisten' then DataModule6.zqAsisten.Close
  else if FTableType = 'matakuliah' then DataModule6.zqMataKuliah.Close;
end;

end.
