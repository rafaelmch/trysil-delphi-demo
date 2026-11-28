unit uListagemVendas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmListagemVendas = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnAlterar: TButton;
    btnExcluir: TButton;
    btnSair: TButton;
    gridVendas: TDBGrid;
    qGeral: TFDQuery;
    dsqGeral: TDataSource;
    qListagemVendas: TFDQuery;
    dsqListagemVendas: TDataSource;
    qListagemVendasIDVENDA: TIntegerField;
    qListagemVendasIDCLIENTE: TIntegerField;
    qListagemVendasDATAVENDA: TSQLTimeStampField;
    qListagemVendasVALORTOTAL: TFMTBCDField;
    qListagemVendasSTATUS: TStringField;
    qListagemVendasNOMECLIENTE: TStringField;
    btnImprimir: TButton;
    procedure btnSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gridVendasDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
  private
    { Private declarations }
    procedure exibirVendas();
  public
    { Public declarations }
    idVenda : Integer;
  end;

var
  frmListagemVendas: TfrmListagemVendas;

implementation

{$R *.dfm}

uses
  Main,
  uVenda,
  uRelatorioPedido;

procedure TfrmListagemVendas.btnAlterarClick(Sender: TObject);
begin
  gridVendasDblClick(Sender);
end;

procedure TfrmListagemVendas.btnExcluirClick(Sender: TObject);
var
  idVenda: Integer;
begin
  idVenda := qListagemVendas.FieldByName('IDVENDA').AsInteger;

  if MessageDlg(
       'Are you sure you want to delete this sale?',
       mtConfirmation,
       [mbYes, mbNo],
       0
     ) = mrYes then
  begin

    // Primeiro excluir os itens
    qGeral.Close;
    qGeral.SQL.Clear;
    qGeral.SQL.Text :=
      'DELETE FROM VENDAITEM WHERE IDVENDA = :IDVENDA';

    qGeral.ParamByName('IDVENDA').AsInteger := idVenda;
    qGeral.ExecSQL;

    // Depois excluir a venda
    qGeral.Close;
    qGeral.SQL.Clear;
    qGeral.SQL.Text :=
      'DELETE FROM VENDA WHERE IDVENDA = :IDVENDA';

    qGeral.ParamByName('IDVENDA').AsInteger := idVenda;
    qGeral.ExecSQL;

    // Atualizar listagem
    qListagemVendas.Close;
    qListagemVendas.Open;

    ShowMessage('Sale deleted succesfully');
  end;
end;

procedure TfrmListagemVendas.btnImprimirClick(Sender: TObject);
begin
  frmRelatorioPedido := TfrmRelatorioPedido.Create(nil);
  try
    frmRelatorioPedido.ImprimirPedido(
      qListagemVendas.FieldByName('IDVENDA').AsInteger
    );
  finally
    frmRelatorioPedido.Free;
    frmRelatorioPedido := nil;
  end;
end;

procedure TfrmListagemVendas.btnSairClick(Sender: TObject);
begin
  frmListagemVendas.Close;
end;

procedure TfrmListagemVendas.exibirVendas();
begin
  qListagemVendas.Close;
  qListagemVendas.Sql.Clear;
  qListagemVendas.Sql.Text :=
    'SELECT ' +
    '    V.IDVENDA, ' +
    '    V.DATAVENDA, ' +
    '    C.IDCLIENTE, ' +
    '    C.NOMECLIENTE, ' +
    '    V.VALORTOTAL, ' +
    '    V.STATUS ' +
    'FROM VENDA V ' +
    'LEFT JOIN CLIENTE C ' +
    '    ON C.IDCLIENTE = V.IDCLIENTE ' +
    'ORDER BY V.IDVENDA';
  qListagemVendas.Open;
end;

procedure TfrmListagemVendas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmListagemVendas := nil;
  Action := caFree;
end;

procedure TfrmListagemVendas.FormShow(Sender: TObject);
begin
  // exibir listagem de vendas
  exibirVendas;
end;

procedure TfrmListagemVendas.gridVendasDblClick(Sender: TObject);
begin
  // Abrir tela para alteração de dados do produto
  Application.CreateForm(TfrmVenda, frmVenda);
  idVenda := qListagemVendas.FieldByName('IDVENDA').AsInteger;
  frmVenda.ShowModal;
end;

end.
