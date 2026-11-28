object frmCadClientes: TfrmCadClientes
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Customer Registration'
  ClientHeight = 213
  ClientWidth = 643
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Position = poMainFormCenter
  OnClose = FormClose
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 172
    Width = 643
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    Caption = 'Panel1'
    ShowCaption = False
    TabOrder = 0
    object btnSair: TButton
      Left = 168
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Close'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = btnSairClick
    end
    object btnSalvar: TButton
      Left = 90
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Save'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnSalvarClick
    end
    object btnNovo: TButton
      Left = 11
      Top = 8
      Width = 75
      Height = 25
      Caption = 'New'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnNovoClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 643
    Height = 172
    Align = alClient
    TabOrder = 1
    object Label15: TLabel
      Left = 25
      Top = 16
      Width = 71
      Height = 13
      Caption = 'Customer ID'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 25
      Top = 62
      Width = 90
      Height = 13
      Caption = 'Customer Name'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 25
      Top = 110
      Width = 30
      Height = 13
      Caption = 'Email'
      FocusControl = dbeEmail
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbeIdCliente: TDBEdit
      Left = 25
      Top = 35
      Width = 134
      Height = 21
      DataField = 'IDCLIENTE'
      DataSource = dsqCliente
      Enabled = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbeEmail: TDBEdit
      Left = 25
      Top = 126
      Width = 600
      Height = 21
      DataField = 'EMAIL'
      DataSource = dsqCliente
      TabOrder = 2
    end
    object dbeNomeCliente: TDBEdit
      Left = 25
      Top = 83
      Width = 600
      Height = 21
      CharCase = ecUpperCase
      DataField = 'NOMECLIENTE'
      DataSource = dsqCliente
      TabOrder = 1
    end
  end
  object qQueryGeral: TFDQuery
    Connection = frmMain.qConexao
    Left = 280
    Top = 8
  end
  object dsqGeral: TDataSource
    Left = 368
    Top = 16
  end
  object DataSet: TSQLDataSet
    Params = <>
    Left = 568
    Top = 16
  end
  object qCliente: TFDQuery
    Connection = frmMain.qConexao
    SQL.Strings = (
      'SELECT * FROM CLIENTE'
      '')
    Left = 624
    Top = 24
    object qClienteIDCLIENTE: TIntegerField
      FieldName = 'IDCLIENTE'
      Origin = 'IDCLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qClienteNOMECLIENTE: TStringField
      FieldName = 'NOMECLIENTE'
      Origin = 'NOMECLIENTE'
      Required = True
      Size = 120
    end
    object qClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 150
    end
  end
  object dsqCliente: TDataSource
    DataSet = qCliente
    Left = 488
    Top = 16
  end
end
