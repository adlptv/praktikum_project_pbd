object Form5: TForm5
  Left = 200
  Top = 150
  Width = 700
  Height = 500
  Caption = 'Nilai Modul'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTitle: TLabel
    Left = 16
    Top = 16
    Width = 83
    Height = 19
    Caption = 'Nilai Modul'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 50
    Width = 684
    Height = 350
    Align = alBottom
    DataSource = DataModule6.dsNilai
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 16
    Top = 410
    Width = 240
    Height = 25
    DataSource = DataModule6.dsNilai
    TabOrder = 1
  end
end
