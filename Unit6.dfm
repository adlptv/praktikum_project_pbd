object DataModule6: TDataModule6
  OldCreateOrder = False
  Left = 192
  Top = 137
  Height = 480
  Width = 696
  object ZConnection1: TZConnection
    ControlsCodePage = cGET_ACP
    AutoEncodeStrings = False
    Connected = True
    HostName = 'localhost'
    Port = 3306
    Database = 'praktikum_db'
    User = 'root'
    Protocol = 'mysql'
    LibraryLocation = 'libmysql.dll'
    Left = 40
    Top = 24
  end
  object zqLogin: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM user')
    Params = <>
    Left = 120
    Top = 24
  end
  object zqMahasiswa: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM mahasiswa')
    Params = <>
    Left = 120
    Top = 80
  end
  object zqAsisten: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM asisten')
    Params = <>
    Left = 200
    Top = 80
  end
  object zqMataKuliah: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM mata_kuliah')
    Params = <>
    Left = 280
    Top = 80
  end
  object zqRuang: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM ruang')
    Params = <>
    Left = 360
    Top = 80
  end
  object zqPraktikum: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM praktikum')
    Params = <>
    Left = 120
    Top = 144
  end
  object zqJadwal: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM jadwal')
    Params = <>
    Left = 200
    Top = 144
  end
  object zqPendaftaran: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM pendaftaran')
    Params = <>
    Left = 120
    Top = 208
  end
  object zqPembayaran: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM pembayaran')
    Params = <>
    Left = 200
    Top = 208
  end
  object zqNilai: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM nilai_modul')
    Params = <>
    Left = 280
    Top = 208
  end
  object dsMahasiswa: TDataSource
    DataSet = zqMahasiswa
    Left = 120
    Top = 112
  end
  object dsAsisten: TDataSource
    DataSet = zqAsisten
    Left = 200
    Top = 112
  end
  object dsMataKuliah: TDataSource
    DataSet = zqMataKuliah
    Left = 280
    Top = 112
  end
  object dsRuang: TDataSource
    DataSet = zqRuang
    Left = 360
    Top = 112
  end
  object dsPraktikum: TDataSource
    DataSet = zqPraktikum
    Left = 120
    Top = 176
  end
  object dsJadwal: TDataSource
    DataSet = zqJadwal
    Left = 200
    Top = 176
  end
  object dsPendaftaran: TDataSource
    DataSet = zqPendaftaran
    Left = 120
    Top = 240
  end
  object dsPembayaran: TDataSource
    DataSet = zqPembayaran
    Left = 200
    Top = 240
  end
  object dsNilai: TDataSource
    DataSet = zqNilai
    Left = 280
    Top = 240
  end
  object zqModul: TZQuery
    Connection = ZConnection1
    SQL.Strings = (
      'SELECT * FROM modul')
    Params = <>
    Left = 360
    Top = 144
  end
  object dsModul: TDataSource
    DataSet = zqModul
    Left = 360
    Top = 176
  end
  object dsLogin: TDataSource
    DataSet = zqLogin
    Left = 120
    Top = 48
  end
end
