unit uVenda;

{
Rafael Hassegawa - Teste prático CartSys
22/09/2026
rafaelmch@gmail.com
(31)99906-1873
}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.DBCtrls,
  Vcl.Grids, Vcl.DBGrids, Vcl.Mask, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmVenda = class(TForm)
    Panel1: TPanel;
    btnFechar: TButton;
    btnGravarVenda: TButton;
    qVenda: TFDQuery;
    qVendaIDVENDA: TIntegerField;
    qVendaIDCLIENTE: TIntegerField;
    qVendaDATAVENDA: TSQLTimeStampField;
    qVendaVALORTOTAL: TFMTBCDField;
    qVendaSTATUS: TStringField;
    dsqVenda: TDataSource;
    qQueryGeral: TFDQuery;
    dsqGeral: TDataSource;
    qVendaItem: TFDQuery;
    dsqVendaItem: TDataSource;
    qVendaItemIDVENDAITEM: TIntegerField;
    qVendaItemIDVENDA: TIntegerField;
    qVendaItemIDPRODUTO: TIntegerField;
    qVendaItemQUANTIDADE: TIntegerField;
    qVendaItemVALORUNITARIO: TFMTBCDField;
    qVendaItemVALORTOTAL: TFMTBCDField;
    qGridItens: TFDQuery;
    dsqGridItens: TDataSource;
    qGridItensIDVENDAITEM: TIntegerField;
    qGridItensIDVENDA: TIntegerField;
    qGridItensIDPRODUTO: TIntegerField;
    qGridItensQUANTIDADE: TIntegerField;
    qGridItensVALORUNITARIO: TFMTBCDField;
    qGridItensVALORTOTAL: TFMTBCDField;
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label4: TLabel;
    lblAlterrar: TLabel;
    dbeIdVenda: TDBEdit;
    dbeIdCliente: TDBEdit;
    dbeDataVenda: TDBEdit;
    edDescricaoProduto: TEdit;
    gridItensVenda: TDBGrid;
    btnSalvarItem: TButton;
    edNomeCliente: TEdit;
    edValorTotalVenda: TEdit;
    cbStatus: TComboBox;
    btnExcluirItem: TButton;
    edIdProduto: TEdit;
    edQuantidade: TEdit;
    edValorUnitario: TEdit;
    edValorTotal: TEdit;
    edIdItem: TEdit;
    Label10: TLabel;
    btnNovaVenda: TButton;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnFecharClick(Sender: TObject);
    procedure btnGravarVendaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbeQuantidadeExit(Sender: TObject);
    procedure btnSalvarItemClick(Sender: TObject);
    procedure dbeIdClienteExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gridItensVendaDblClick(Sender: TObject);
    procedure edIdProdutoExit(Sender: TObject);
    procedure edQuantidadeExit(Sender: TObject);
    procedure dbeDataVendaExit(Sender: TObject);
    procedure btnNovaVendaClick(Sender: TObject);
    procedure dbeIdClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edIdProdutoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    alterando: Boolean;
    alterandoItem : Boolean;
    procedure LimpaCamposItens;
    procedure InserirItem;
    procedure AtualizarItem;
    procedure CarregarItens;
    procedure AtualizarTotalVenda;
  public
    { Public declarations }
  end;

var
  frmVenda: TfrmVenda;

implementation

{$R *.dfm}

uses
  Main,
  uListagemVendas,
  uListagemClientes,
  uListagemProdutos;

procedure TfrmVenda.btnGravarVendaClick(Sender: TObject);
begin
  qQueryGeral.Close;
  qQueryGeral.SQL.Clear;
  qQueryGeral.SQL.Text :=
    'UPDATE VENDA ' +
    'SET ' +
    '  IDCLIENTE = :IDCLIENTE, ' +
    '  DATAVENDA = :DATAVENDA, ' +
    '  VALORTOTAL = :VALORTOTAL, ' +
    '  STATUS = :STATUS ' +
    'WHERE IDVENDA = :IDVENDA';

  qQueryGeral.ParamByName('IDCLIENTE').AsInteger := StrToInt(dbeIdCliente.Text);
  qQueryGeral.ParamByName('DATAVENDA').AsDate := StrToDate(dbeDataVenda.Text);
  qQueryGeral.ParamByName('VALORTOTAL').AsCurrency := StrToCurr(edValorTotalVenda.Text);
  //qQueryGeral.ParamByName('STATUS').AsString := dbeStatus.Text;
  qQueryGeral.ParamByName('STATUS').AsString := cbStatus.Text;
  qQueryGeral.ParamByName('IDVENDA').AsInteger := StrToInt(dbeIdVenda.Text);

  try
    qQueryGeral.ExecSQL;
    ShowMessage('Sale saved successfully!');
  except
    ShowMessage('Error saving sale.');
    Exit;
  end;

  if Assigned(frmListagemVendas) then
    frmListagemVendas.qListagemVendas.Refresh;

  btnNovaVenda.Enabled := true;
end;

procedure TfrmVenda.btnNovaVendaClick(Sender: TObject);
begin
  // nova venda
  alterando := false;

  if not qVenda.Active then
    qVenda.Open;

  if qVenda.State in [dsInsert, dsEdit] then
    qVenda.Cancel;

  qVenda.Append;

  if not qVendaItem.Active then
    qVendaItem.Open;

  qQueryGeral.Close;
  qQueryGeral.SQL.Text :=
    'INSERT INTO VENDA (DATAVENDA, IDCLIENTE, VALORTOTAL, STATUS) ' +
    'VALUES (CURRENT_DATE, 0, 0, ''PENDENTE'') ' +
    'RETURNING IDVENDA';

  qQueryGeral.Open;

  qGridItens.Close;

  dbeIdVenda.Text := qQueryGeral.FieldByName('IDVENDA').AsString;

  edNomeCliente.Text := '';
  btnNovaVenda.Enabled := false;
  dbeIdCliente.SetFocus;
end;

procedure TfrmVenda.btnSalvarItemClick(Sender: TObject);
begin
  if alterandoItem then
    AtualizarItem
  else
    InserirItem;

  CarregarItens;
  AtualizarTotalVenda;
  limpaCamposItens;

  alterandoItem := False;
end;

procedure TfrmVenda.btnFecharClick(Sender: TObject);
begin
  alterando := false;
  frmVenda.close;
end;

procedure TfrmVenda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmVenda := nil;
  Action := caFree;
end;

procedure TfrmVenda.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //pular campo com o ENTER
  if key = #13 then
  begin
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmVenda.FormShow(Sender: TObject);
begin
  if Assigned(frmListagemVendas) then
  begin
    // ALTERAÇÃO (Venda)
    alterando := true;

    lblAlterrar.Visible := true;

    qVenda.Close;
    qVenda.SQL.Clear;
    qVenda.SQL.Text :=
      'SELECT * FROM VENDA ' +
      'WHERE IDVENDA = :IDVENDA';

    qVenda.ParamByName('IDVENDA').AsInteger :=
      frmListagemVendas.idVenda;

    qVenda.Open;

    cbStatus.Text :=
      qVenda.FieldByName('STATUS').AsString;

    qVenda.Edit;

    // Itens da venda
    qGridItens.Close;
    qGridItens.SQL.Clear;
    qGridItens.SQL.Text :=
      'SELECT * FROM VENDAITEM ' +
      'WHERE IDVENDA = :IDVENDA';

    qGridItens.ParamByName('IDVENDA').AsInteger :=
      frmListagemVendas.idVenda;

    qGridItens.Open;
    qVendaItem.Open;

    edValorTotalVenda.Text := frmListagemVendas.qListagemVendas.FieldByName('VALORTOTAL').AsString;

    dbeIdClienteExit(dbeIdCliente);
    dbeIdCliente.SetFocus;
  end
  else
  begin
    // INCLUSÃO
    dbeIdCliente.Text := '0';

    alterando := false;
    alterandoItem := false;

    qVenda.Close;
    qVenda.SQL.Clear;
    qVenda.SQL.Text :=
      'SELECT * FROM VENDA';

    qVenda.Open;
    qVenda.Append;

    if not qVendaItem.Active then
      qVendaItem.Open;

    qQueryGeral.Close;
    qQueryGeral.SQL.Text :=
      'INSERT INTO VENDA (DATAVENDA, IDCLIENTE, VALORTOTAL, STATUS) ' +
      'VALUES (CURRENT_DATE, 0, 0, ''PENDENTE'') ' +
      'RETURNING IDVENDA';

    qQueryGeral.Open;

    dbeIdVenda.Text := qQueryGeral.FieldByName('IDVENDA').AsString;

    dbeIdCliente.SetFocus;
  end;
end;

procedure TfrmVenda.gridItensVendaDblClick(Sender: TObject);
begin
  // carregar dados do item
  alterandoItem := true;
  edIdItem.Text := qGridItens.FieldByName('IDVENDAITEM').AsString;
  edIdProduto.Text := qGridItens.FieldByName('IDPRODUTO').AsString;
  edIdProdutoExit(edIdProduto);
  //dbeIdProdutoExit(edIdProduto);
  edQuantidade.Text := qGridItens.FieldByName('QUANTIDADE').AsString;
  edValorUnitario.Text := qGridItens.FieldByName('VALORUNITARIO').AsString;
  edValorTotal.Text := qGridItens.FieldByName('VALORTOTAL').AsString;
  qGridItens.Edit;
end;

procedure TfrmVenda.dbeDataVendaExit(Sender: TObject);
var
  ldData: TDateTime;
begin
  if not TryStrToDate(dbeDataVenda.Text, ldData) then
  begin
    ShowMessage('Please enter a valid date.');
    dbeDataVenda.SetFocus;
    Exit;
  end;
end;

procedure TfrmVenda.dbeIdClienteExit(Sender: TObject);
var
  liIdCliente : integer;
begin
  if not tryStrToInt(dbeIdCliente.Text, liIdCliente) then
  begin
    ShowMessage('Please enter a valid ID.');
    dbeIdCliente.SetFocus;
    Exit;
  end;

  // não prosseguir se não houver informado um cliente
  if StrToInt(dbeIdCliente.Text) <= 0  then
  begin
    ShowMessage('Customer ID cannot be negative.');
    dbeIdCliente.SetFocus;
    Exit;
  end;

  // buscar produto pelo ID digitado
  qQueryGeral.SQL.Text :=
    'SELECT NOMECLIENTE FROM CLIENTE WHERE IDCLIENTE = :IDCLIENTE';

  qQueryGeral.ParamByName('IDCLIENTE').AsInteger := StrToInt(dbeIdCliente.Text);
  qQueryGeral.Open;

  // validar existência do cliente
  if qQueryGeral.RecordCount = 0 then
  begin
    ShowMessage('Customer not found.');
    dbeIdCliente.SetFocus;
    Exit;
  end;

  edNomeCliente.Text := qQueryGeral.FieldByName('NOMECLIENTE').AsString;
  dbeDataVenda.SetFocus;
end;

procedure TfrmVenda.dbeIdClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F6 then
  begin
    frmListagemClientes := TfrmListagemClientes.Create(Self);
    try
      frmListagemClientes.btnAlterar.Visible := false;
      frmListagemClientes.btnExcluir.Visible := false;
      frmListagemClientes.btnSair.Visible := false;
      frmListagemClientes.ShowModal;
    finally
      FreeAndNil(frmListagemClientes);
    end;
  end;
end;

procedure TfrmVenda.dbeQuantidadeExit(Sender: TObject);
var
  lcValorTotal : Currency;
begin
  lcValorTotal := StrToInt(edQuantidade.Text) * StrToCurr(edValorUnitario.Text);
  edValorTotal.Text := CurrToStr(lcValorTotal);
end;

procedure TfrmVenda.edIdProdutoExit(Sender: TObject);
var
  liCodProduto : integer;
begin
  if not TryStrToInt(edIdProduto.Text, liCodProduto) then
  begin
    ShowMessage('Atenção! Informe um código de produto válido!');
    edIdProduto.SetFocus;
    Exit;
  end;

  if liCodProduto <= 0 then
  begin
    ShowMessage('Product ID must be greater than zero.');
    edIdProduto.SetFocus;
    Exit;
  end;

  // buscar produto pelo ID digitado
  qQueryGeral.SQL.Text :=
    'SELECT DESCRICAO, PRECO FROM PRODUTO WHERE IDPRODUTO = :IDPRODUTO';

  qQueryGeral.ParamByName('IDPRODUTO').AsInteger := StrToInt(edIdProduto.Text);
  qQueryGeral.Open;

  // verifica se existe produto com esse código
  if qQueryGeral.RecordCount = 0 then
  begin
    ShowMessage('Product not found.');
    edIdProduto.SetFocus;
    Exit;
  end;

  edDescricaoProduto.Text := qQueryGeral.FieldByName('DESCRICAO').AsString;
  edValorUnitario.Text := qQueryGeral.FieldByName('PRECO').AsString;

  edQuantidade.SetFocus;
end;

procedure TfrmVenda.edIdProdutoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F8 then
  begin
    frmListagemProdutos := TfrmListagemProdutos.Create(Self);
    try
      frmListagemProdutos.Panel2.Visible := false;
      frmListagemProdutos.ShowModal;
    finally
      FreeAndNil(frmListagemProdutos);
    end;
  end;
end;

procedure TfrmVenda.edQuantidadeExit(Sender: TObject);
var
  liQuantidade : Integer;
  lcValorTotal : Currency;
begin
  // não prosseguir se não houver informado um produto
  if not TryStrToInt(edQuantidade.Text, liQuantidade) then
  begin
    ShowMessage('Please enter a valid quantity.');
    edQuantidade.SetFocus;
    Exit;
  end;

  if liQuantidade <= 0 then
  begin
    ShowMessage('Quantity must be greater than zero.');
    edQuantidade.SetFocus;
    Exit;
  end;

  lcValorTotal :=
    liQuantidade * StrToCurr(edValorUnitario.Text);

  edValorTotal.Text := CurrToStr(lcValorTotal);
end;

procedure TfrmVenda.limpaCamposItens();
begin
  edIdItem.Text := '';
  edIdProduto.Text := '';
  edDescricaoProduto.Text := '';
  edQuantidade.Text := '';
  edValorUnitario.Text := '';
  edValorTotal.Text := '';
end;

procedure TfrmVenda.InserirItem;
begin
  qQueryGeral.Close;
  qQueryGeral.SQL.Text :=
    'INSERT INTO VENDAITEM ' +
    '(IDVENDA, IDPRODUTO, QUANTIDADE, VALORUNITARIO, VALORTOTAL) ' +
    'VALUES ' +
    '(:IDVENDA, :IDPRODUTO, :QUANTIDADE, :VALORUNITARIO, :VALORTOTAL)';

  qQueryGeral.ParamByName('IDVENDA').AsInteger :=
    StrToInt(dbeIdVenda.Text);

  qQueryGeral.ParamByName('IDPRODUTO').AsInteger :=
    StrToInt(edIdProduto.Text);

  qQueryGeral.ParamByName('QUANTIDADE').AsInteger :=
    StrToInt(edQuantidade.Text);

  qQueryGeral.ParamByName('VALORUNITARIO').AsCurrency :=
    StrToCurr(edValorUnitario.Text);

  qQueryGeral.ParamByName('VALORTOTAL').AsCurrency :=
    StrToCurr(edValorTotal.Text);

  qQueryGeral.ExecSQL;
end;

procedure TfrmVenda.AtualizarItem;
begin
  qQueryGeral.Close;
  qQueryGeral.SQL.Text :=
    'UPDATE VENDAITEM SET ' +
    'IDVENDA = :IDVENDA, ' +
    'IDPRODUTO = :IDPRODUTO, ' +
    'QUANTIDADE = :QUANTIDADE, ' +
    'VALORUNITARIO = :VALORUNITARIO, ' +
    'VALORTOTAL = :VALORTOTAL ' +
    'WHERE IDVENDAITEM = :IDVENDAITEM';

  qQueryGeral.ParamByName('IDVENDA').AsInteger :=
    StrToInt(dbeIdVenda.Text);

  qQueryGeral.ParamByName('IDPRODUTO').AsInteger :=
    StrToInt(edIdProduto.Text);

  qQueryGeral.ParamByName('QUANTIDADE').AsInteger :=
    StrToInt(edQuantidade.Text);

  qQueryGeral.ParamByName('VALORUNITARIO').AsCurrency :=
    StrToCurr(edValorUnitario.Text);

  qQueryGeral.ParamByName('VALORTOTAL').AsCurrency :=
    StrToCurr(edValorTotal.Text);

  qQueryGeral.ParamByName('IDVENDAITEM').AsInteger :=
    StrToInt(edIdItem.Text);

  qQueryGeral.ExecSQL;
end;

procedure TfrmVenda.CarregarItens;
begin
  qGridItens.Close;
  qGridItens.SQL.Text :=
    'SELECT * ' +
    'FROM VENDAITEM ' +
    'WHERE IDVENDA = :IDVENDA';

  qGridItens.ParamByName('IDVENDA').AsInteger :=
    StrToInt(dbeIdVenda.Text);

  qGridItens.Open;
end;

procedure TfrmVenda.AtualizarTotalVenda;
begin
  qQueryGeral.Close;
  qQueryGeral.SQL.Text :=
    'SELECT CAST(SUM(VALORTOTAL) AS NUMERIC(15,2)) AS VALORTOTAL ' +
    'FROM VENDAITEM ' +
    'WHERE IDVENDA = :IDVENDA';

  qQueryGeral.ParamByName('IDVENDA').AsInteger :=
    StrToInt(dbeIdVenda.Text);

  qQueryGeral.Open;

  edValorTotalVenda.Text :=
    qQueryGeral.FieldByName('VALORTOTAL').AsString;
end;

end.
