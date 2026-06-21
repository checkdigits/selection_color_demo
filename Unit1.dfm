object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Selection color'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitTop = -2
    object Label1: TLabel
      Left = 82
      Top = 1
      Width = 272
      Height = 21
      Align = alClient
      Alignment = taCenter
      Caption = 'Click "fill" and then an item in either list'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object Button1: TButton
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 75
      Height = 33
      Align = alLeft
      Caption = 'Fill'
      TabOrder = 0
      OnClick = Button1Click
      ExplicitLeft = 24
      ExplicitTop = 8
      ExplicitHeight = 25
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 624
    Height = 400
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 232
    ExplicitTop = 224
    ExplicitWidth = 185
    ExplicitHeight = 41
    object ListBox1: TListBox
      AlignWithMargins = True
      Left = 4
      Top = 4
      Width = 181
      Height = 392
      Align = alLeft
      ItemHeight = 15
      TabOrder = 0
      OnClick = ListBox1Click
    end
    object ListView1: TListView
      AlignWithMargins = True
      Left = 191
      Top = 4
      Width = 429
      Height = 392
      Align = alClient
      Columns = <>
      HideSelection = False
      TabOrder = 1
      ViewStyle = vsList
      OnClick = ListView1Click
      OnCustomDrawItem = ListView1CustomDrawItem
      ExplicitTop = 6
    end
  end
end
