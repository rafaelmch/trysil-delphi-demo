object frmCadProdutos: TfrmCadProdutos
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Product Registration'
  ClientHeight = 173
  ClientWidth = 742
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
    Top = 132
    Width = 742
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    Caption = 'Panel1'
    ShowCaption = False
    TabOrder = 0
    object btnSair: TButton
      Left = 160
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
      Left = 82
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
      Left = 5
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
    Width = 742
    Height = 132
    Align = alClient
    TabOrder = 1
    object Label15: TLabel
      Left = 25
      Top = 16
      Width = 60
      Height = 13
      Caption = 'Product ID'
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
      Width = 64
      Height = 13
      Caption = 'Description'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 645
      Top = 62
      Width = 28
      Height = 13
      Caption = 'Price'
      FocusControl = dbePreco
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbeIdProduto: TDBEdit
      Left = 25
      Top = 35
      Width = 134
      Height = 21
      DataField = 'IDPRODUTO'
      DataSource = dsqProduto
      ReadOnly = True
      TabOrder = 0
    end
    object dbeDescricaoProduto: TDBEdit
      Left = 25
      Top = 81
      Width = 600
      Height = 21
      CharCase = ecUpperCase
      DataField = 'DESCRICAO'
      DataSource = dsqProduto
      TabOrder = 1
    end
    object dbePreco: TDBEdit
      Left = 645
      Top = 81
      Width = 65
      Height = 21
      DataField = 'PRECO'
      DataSource = dsqProduto
      TabOrder = 2
      OnExit = dbePrecoExit
    end
  end
  object qProduto: TFDQuery
    Connection = frmMain.qConexao
    SQL.Strings = (
      'SELECT * FROM PRODUTO')
    Left = 480
    Top = 16
    object qProdutoIDPRODUTO: TIntegerField
      FieldName = 'IDPRODUTO'
      Origin = 'IDPRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qProdutoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'DESCRICAO'
      Required = True
      Size = 150
    end
    object qProdutoPRECO: TFMTBCDField
      FieldName = 'PRECO'
      Origin = 'PRECO'
      Required = True
      Precision = 18
      Size = 2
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
  object dsqProduto: TDataSource
    DataSet = qProduto
    Left = 584
    Top = 24
  end
end
