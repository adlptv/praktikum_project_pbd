object Form2: TForm2
  Left = 400
  Top = 200
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Login System'
  ClientHeight = 220
  ClientWidth = 350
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
  object Label1: TLabel
    Left = 40
    Top = 72
    Width = 48
    Height = 13
    Caption = 'Username'
  end
  object Label2: TLabel
    Left = 40
    Top = 112
    Width = 46
    Height = 13
    Caption = 'Password'
  end
  object Label3: TLabel
    Left = 88
    Top = 24
    Width = 168
    Height = 24
    Caption = 'Sistem Praktikum'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -19
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object edtUsername: TEdit
    Left = 104
    Top = 69
    Width = 185
    Height = 21
    TabOrder = 0
  end
  object edtPassword: TEdit
    Left = 104
    Top = 109
    Width = 185
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
  end
  object btnLogin: TBitBtn
    Left = 104
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Login'
    TabOrder = 2
    OnClick = btnLoginClick
  end
  object btnExit: TBitBtn
    Left = 214
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Exit'
    TabOrder = 3
    OnClick = btnExitClick
  end
end
