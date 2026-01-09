object Form3: TForm3
  Left = 250
  Top = 150
  Width = 700
  Height = 500
  Caption = 'Master Data'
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 684
    Height = 41
    Align = alTop
    Caption = ' '
    TabOrder = 0
    object LabelTitle: TLabel
      Left = 16
      Top = 12
      Width = 100
      Height = 19
      Caption = 'Master Data'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 684
    Height = 350
    Align = alClient
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 391
    Width = 684
    Height = 35
    Align = alBottom
    TabOrder = 2
  end
  object ButtonClose: TButton
    Left = 600
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 3
    OnClick = ButtonCloseClick
  end
end
