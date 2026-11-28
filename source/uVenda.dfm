object frmVenda: TfrmVenda
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Sales'
  ClientHeight = 624
  ClientWidth = 893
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
    Top = 583
    Width = 893
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    Caption = 'Panel1'
    ShowCaption = False
    TabOrder = 0
    object btnFechar: TButton
      Left = 194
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
      OnClick = btnFecharClick
    end
    object btnGravarVenda: TButton
      Left = 93
      Top = 8
      Width = 95
      Height = 25
      Caption = 'Save Sale'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = btnGravarVendaClick
    end
    object btnNovaVenda: TButton
      Left = 9
      Top = 8
      Width = 79
      Height = 25
      Caption = 'New Sale'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btnNovaVendaClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 893
    Height = 583
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 28
      Top = 24
      Width = 40
      Height = 13
      Caption = 'Sale ID'
      FocusControl = dbeIdVenda
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 225
      Top = 24
      Width = 237
      Height = 13
      Caption = 'Customer ID (Press F6 to find a customer)'
      FocusControl = dbeIdCliente
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 28
      Top = 72
      Width = 54
      Height = 13
      Caption = 'Sale Date'
      FocusControl = dbeDataVenda
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 28
      Top = 122
      Width = 37
      Height = 13
      Caption = 'Status'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 89
      Top = 184
      Width = 216
      Height = 13
      Caption = 'Product ID (Press F8 to find a product)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 28
      Top = 240
      Width = 49
      Height = 13
      Caption = 'Quantity'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 102
      Top = 240
      Width = 54
      Height = 13
      Caption = 'Unit Price'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 228
      Top = 240
      Width = 55
      Height = 13
      Caption = 'Line Total'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 27
      Top = 547
      Width = 56
      Height = 13
      Caption = 'Sale Total'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblAlterrar: TLabel
      Left = 28
      Top = 293
      Width = 195
      Height = 13
      Caption = 'Duplo clique no item para alter'#225'-lo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
      Visible = False
    end
    object Label10: TLabel
      Left = 28
      Top = 184
      Width = 44
      Height = 13
      Caption = 'Item ID'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbeIdVenda: TDBEdit
      Left = 28
      Top = 40
      Width = 134
      Height = 21
      DataField = 'IDVENDA'
      DataSource = dsqVenda
      TabOrder = 0
    end
    object dbeIdCliente: TDBEdit
      Left = 225
      Top = 40
      Width = 54
      Height = 21
      DataField = 'IDCLIENTE'
      DataSource = dsqVenda
      TabOrder = 1
      OnExit = dbeIdClienteExit
      OnKeyDown = dbeIdClienteKeyDown
    end
    object dbeDataVenda: TDBEdit
      Left = 28
      Top = 92
      Width = 134
      Height = 21
      DataField = 'DATAVENDA'
      DataSource = dsqVenda
      TabOrder = 3
      OnExit = dbeDataVendaExit
    end
    object edDescricaoProduto: TEdit
      Left = 163
      Top = 200
      Width = 349
      Height = 21
      Enabled = False
      ReadOnly = True
      TabOrder = 7
    end
    object gridItensVenda: TDBGrid
      Left = 28
      Top = 312
      Width = 845
      Height = 217
      DataSource = dsqGridItens
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 13
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnDblClick = gridItensVendaDblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'IDVENDAITEM'
          Title.Caption = 'Item ID'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IDPRODUTO'
          Title.Caption = 'Product ID'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 92
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'QUANTIDADE'
          Title.Caption = 'Quantity'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 87
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALORUNITARIO'
          Title.Caption = 'Unit Price'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 133
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VALORTOTAL'
          Title.Caption = 'Line Total'
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -11
          Title.Font.Name = 'Tahoma'
          Title.Font.Style = [fsBold]
          Width = 160
          Visible = True
        end>
    end
    object btnSalvarItem: TButton
      Left = 350
      Top = 254
      Width = 101
      Height = 25
      Caption = 'Save Item'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = btnSalvarItemClick
    end
    object edNomeCliente: TEdit
      Left = 288
      Top = 40
      Width = 290
      Height = 21
      Enabled = False
      TabOrder = 2
    end
    object edValorTotalVenda: TEdit
      Left = 152
      Top = 544
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 14
    end
    object cbStatus: TComboBox
      Left = 28
      Top = 141
      Width = 145
      Height = 21
      TabOrder = 4
      Text = 'PENDENTE'
      Items.Strings = (
        'PENDING'
        'PAID'
        'CANCELLED')
    end
    object btnExcluirItem: TButton
      Left = 457
      Top = 254
      Width = 101
      Height = 25
      Caption = 'Remove Item'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
      OnClick = btnSalvarItemClick
    end
    object edIdProduto: TEdit
      Left = 89
      Top = 200
      Width = 59
      Height = 21
      TabOrder = 6
      OnExit = edIdProdutoExit
      OnKeyDown = edIdProdutoKeyDown
    end
    object edQuantidade: TEdit
      Left = 28
      Top = 256
      Width = 59
      Height = 21
      TabOrder = 8
      OnExit = edQuantidadeExit
    end
    object edValorUnitario: TEdit
      Left = 102
      Top = 255
      Width = 106
      Height = 21
      Enabled = False
      TabOrder = 9
    end
    object edValorTotal: TEdit
      Left = 228
      Top = 255
      Width = 106
      Height = 21
      Enabled = False
      TabOrder = 10
    end
    object edIdItem: TEdit
      Left = 28
      Top = 200
      Width = 51
      Height = 21
      Enabled = False
      TabOrder = 5
    end
  end
  object qVenda: TFDQuery
    Connection = frmMain.qConexao
    SQL.Strings = (
      'SELECT * FROM VENDA')
    Left = 672
    Top = 32
    object qVendaIDVENDA: TIntegerField
      FieldName = 'IDVENDA'
      Origin = 'IDVENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qVendaIDCLIENTE: TIntegerField
      FieldName = 'IDCLIENTE'
      Origin = 'IDCLIENTE'
      Required = True
    end
    object qVendaDATAVENDA: TSQLTimeStampField
      FieldName = 'DATAVENDA'
      Origin = 'DATAVENDA'
      Required = True
      EditMask = '!99/99/0000;1;_'
    end
    object qVendaVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Origin = 'VALORTOTAL'
      Required = True
      Precision = 18
      Size = 2
    end
    object qVendaSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'STATUS'
      Required = True
    end
  end
  object dsqVenda: TDataSource
    DataSet = qVenda
    Left = 584
    Top = 48
  end
  object qQueryGeral: TFDQuery
    Connection = frmMain.qConexao
    Left = 592
    Top = 112
  end
  object dsqGeral: TDataSource
    Left = 672
    Top = 112
  end
  object qVendaItem: TFDQuery
    Connection = frmMain.qConexao
    SQL.Strings = (
      'SELECT * FROM VENDAITEM')
    Left = 496
    Top = 144
    object qVendaItemIDVENDAITEM: TIntegerField
      FieldName = 'IDVENDAITEM'
      Origin = 'IDVENDAITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qVendaItemIDVENDA: TIntegerField
      FieldName = 'IDVENDA'
      Origin = 'IDVENDA'
      Required = True
    end
    object qVendaItemIDPRODUTO: TIntegerField
      FieldName = 'IDPRODUTO'
      Origin = 'IDPRODUTO'
      Required = True
    end
    object qVendaItemQUANTIDADE: TIntegerField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Required = True
    end
    object qVendaItemVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      Origin = 'VALORUNITARIO'
      Required = True
      Precision = 18
      Size = 2
    end
    object qVendaItemVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Origin = 'VALORTOTAL'
      Required = True
      Precision = 18
      Size = 2
    end
  end
  object dsqVendaItem: TDataSource
    DataSet = qVendaItem
    Left = 584
    Top = 160
  end
  object qGridItens: TFDQuery
    Connection = frmMain.qConexao
    SQL.Strings = (
      'SELECT * FROM VENDAITEM')
    Left = 752
    Top = 72
    object qGridItensIDVENDAITEM: TIntegerField
      FieldName = 'IDVENDAITEM'
      Origin = 'IDVENDAITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qGridItensIDVENDA: TIntegerField
      FieldName = 'IDVENDA'
      Origin = 'IDVENDA'
    end
    object qGridItensIDPRODUTO: TIntegerField
      FieldName = 'IDPRODUTO'
      Origin = 'IDPRODUTO'
      Required = True
    end
    object qGridItensQUANTIDADE: TIntegerField
      FieldName = 'QUANTIDADE'
      Origin = 'QUANTIDADE'
      Required = True
    end
    object qGridItensVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      Origin = 'VALORUNITARIO'
      Required = True
      Precision = 18
      Size = 2
    end
    object qGridItensVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Origin = 'VALORTOTAL'
      Required = True
      Precision = 18
      Size = 2
    end
  end
  object dsqGridItens: TDataSource
    DataSet = qGridItens
    Left = 792
    Top = 128
  end
end
