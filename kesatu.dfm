object Form1: TForm1
  Left = 200
  Top = 150
  Width = 800
  Height = 600
  Caption = 'Main Menu - Sistem Praktikum'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object LabelUser: TLabel
    Left = 16
    Top = 500
    Width = 32
    Height = 13
    Caption = 'User: -'
  end
  object LabelRole: TLabel
    Left = 16
    Top = 520
    Width = 32
    Height = 13
    Caption = 'Role: -'
  end
  object MainMenu1: TMainMenu
    Left = 40
    Top = 32
    object MenuFile: TMenuItem
      Caption = 'File'
      object MenuLogout: TMenuItem
        Caption = 'Logout'
        OnClick = MenuLogoutClick
      end
      object MenuExit: TMenuItem
        Caption = 'Exit'
        OnClick = MenuExitClick
      end
    end
    object MenuDataMaster: TMenuItem
      Caption = 'Data Master'
      object MenuMahasiswa: TMenuItem
        Caption = 'Mahasiswa'
        OnClick = MenuMahasiswaClick
      end
      object MenuAsisten: TMenuItem
        Caption = 'Asisten'
        OnClick = MenuAsistenClick
      end
      object MenuMataKuliah: TMenuItem
        Caption = 'Mata Kuliah'
        OnClick = MenuMataKuliahClick
      end
    end
    object MenuTransaksi: TMenuItem
      Caption = 'Transaksi'
      object MenuPendaftaran: TMenuItem
        Caption = 'Pendaftaran'
        OnClick = MenuPendaftaranClick
      end
      object MenuPembayaran: TMenuItem
        Caption = 'Pembayaran'
        OnClick = MenuPembayaranClick
      end
    end
    object MenuLaporan: TMenuItem
      Caption = 'Laporan'
      object MenuNilai: TMenuItem
        Caption = 'Nilai Modul'
        OnClick = MenuNilaiClick
      end
    end
  end
end
