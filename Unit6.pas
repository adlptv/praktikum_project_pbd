unit Unit6;

interface

uses
  SysUtils, Classes, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ZAbstractConnection, ZConnection;

type
  TDataModule6 = class(TDataModule)
    ZConnection1: TZConnection;
    zqLogin: TZQuery;
    zqMahasiswa: TZQuery;
    zqAsisten: TZQuery;
    zqMataKuliah: TZQuery;
    zqRuang: TZQuery;
    zqPraktikum: TZQuery;
    zqJadwal: TZQuery;
    zqPendaftaran: TZQuery;
    zqPembayaran: TZQuery;
    zqNilai: TZQuery;
    dsMahasiswa: TDataSource;
    dsAsisten: TDataSource;
    dsMataKuliah: TDataSource;
    dsRuang: TDataSource;
    dsPraktikum: TDataSource;
    dsJadwal: TDataSource;
    dsPendaftaran: TDataSource;
    dsPembayaran: TDataSource;
    dsNilai: TDataSource;
    zqModul: TZQuery;
    dsModul: TDataSource;
    dsLogin: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DataModule6: TDataModule6;

implementation

{$R *.dfm}

end.