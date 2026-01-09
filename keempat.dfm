object Form4: TForm4
  Left = 300
  Top = 150
  Width = 600
  Height = 500
  Caption = 'Transaksi'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTitle: TLabel
    Left = 24
    Top = 16
    Width = 100
    Height = 19
    Caption = 'Transaksi'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label1: TLabel
    Left = 24
    Top = 60
    Width = 11
    Height = 13
    Caption = 'ID'
  end
  object Label2: TLabel
    Left = 24
    Top = 90
    Width = 20
    Height = 13
    Caption = 'NIM'
  end
  object Label3: TLabel
    Left = 24
    Top = 120
    Width = 47
    Height = 13
    Caption = 'ID Prakt.'
  end
  object edtID: TDBEdit
    Left = 100
    Top = 57
    Width = 121
    Height = 21
    TabOrder = 0
  end
  object edtNIM: TDBEdit
    Left = 100
    Top = 87
    Width = 121
    Height = 21
    TabOrder = 1
  end
  object edtPraktikum: TDBEdit
    Left = 100
    Top = 117
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object btnSave: TButton
    Left = 100
    Top = 380
    Width = 75
    Height = 25
    Caption = 'Simpan'
    TabOrder = 3
    OnClick = btnSaveClick
  end
  object btnCancel: TButton
    Left = 190
    Top = 380
    Width = 75
    Height = 25
    Caption = 'Batal'
    TabOrder = 4
  end
  object DBNavigator1: TDBNavigator
    Left = 24
    Top = 340
    Width = 240
    Height = 25
    TabOrder = 5
  end
  object PanelPembayaran: TPanel
    Left = 250
    Top = 50
    Width = 320
    Height = 300
    TabOrder = 6
    object ImageBukti: TImage
      Left = 16
      Top = 40
      Width = 200
      Height = 150
      Stretch = True
    end
    object Label4: TLabel
      Left = 16
      Top = 8
      Width = 33
      Height = 13
      Caption = 'Jumlah'
    end
    object btnUpload: TButton
      Left = 16
      Top = 200
      Width = 100
      Height = 25
      Caption = 'Upload Bukti'
      TabOrder = 0
      OnClick = btnUploadClick
    end
    object edtJumlah: TDBEdit
      Left = 60
      Top = 5
      Width = 121
      Height = 21
      TabOrder = 1
    end
  end
  object OpenPictureDialog1: TOpenPictureDialog
    Filter = 'Images (*.jpg;*.jpeg;*.bmp)|*.jpg;*.jpeg;*.bmp'
    Left = 520
    Top = 16
  end
end
