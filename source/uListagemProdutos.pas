unit uListagemProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids;

type
  TfrmListagemProdutos = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnAlterar: TButton;
    btnExcluir: TButton;
    btnSair: TButton;
    dsqGeral: TDataSource;
    qGeral: TFDQuery;
    qListagemProdutos: TFDQuery;
    qListagemProdutosIDPRODUTO: TIntegerField;
    qListagemProdutosDESCRICAO: TStringField;
    qListagemProdutosPRECO: TFMTBCDField;
    dsqListagemProdutos: TDataSource;
    DBGrid1: TDBGrid;
    procedure FormShow(Sender: TObject);
    procedure gridListagemProdutosDblClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure exibirProdutos();
  public
    { Public declarations }
    idProduto : Integer;
  end;

var
  frmListagemProdutos: TfrmListagemProdutos;

implementation

{$R *.dfm}

uses
  Main,
  uCadProdutos,
  uVenda;

procedure TfrmListagemProdutos.btnAlterarClick(Sender: TObject);
begin
  gridListagemProdutosDblClick(Sender);
end;

procedure TfrmListagemProdutos.btnExcluirClick(Sender: TObject);
var
  lidProduto: Integer;
begin
  if qListagemProdutos.IsEmpty then
  begin
    ShowMessage('Select a product to delete.');
    Exit;
  end;

  lidProduto :=
    qListagemProdutos.FieldByName('IDPRODUTO').AsInteger;

  // Verificar se o produto está vinculado a alguma venda
  qGeral.Close;
  qGeral.SQL.Clear;
  qGeral.SQL.Text :=
    'SELECT COUNT(*) AS TOTAL ' +
    'FROM VENDAITEM ' +
    'WHERE IDPRODUTO = :IDPRODUTO';

  qGeral.ParamByName('IDPRODUTO').AsInteger := lidProduto;
  qGeral.Open;

  if qGeral.FieldByName('TOTAL').AsInteger > 0 then
  begin
      ShowMessage(
        'This product cannot be deleted because it is included in one or more sales.'
      );
    Exit;
  end;

  // Confirmar exclusão
  if MessageDlg(
       'Are you sure you want to delete this product?',
       mtConfirmation,
       [mbYes, mbNo],
       0
     ) <> mrYes then
    Exit;

  // Excluir produto
  qGeral.Close;
  qGeral.SQL.Clear;
  qGeral.SQL.Text :=
    'DELETE FROM PRODUTO WHERE IDPRODUTO = :IDPRODUTO';

  qGeral.ParamByName('IDPRODUTO').AsInteger := lidProduto;
  qGeral.ExecSQL;

  exibirProdutos;

  ShowMessage('Product deleted successfully');
end;

procedure TfrmListagemProdutos.btnSairClick(Sender: TObject);
begin
  frmListagemProdutos.Close;
end;

procedure TfrmListagemProdutos.gridListagemProdutosDblClick(Sender: TObject);
begin
  if Assigned(frmVenda) then
  begin
    frmVenda.edIdProduto.Text := qListagemProdutos.FieldByName('IDPRODUTO').AsString;
    frmVenda.edDescricaoProduto.Text := qListagemProdutos.FieldByName('DESCRICAO').AsString;
    frmListagemProdutos.Close;
  end
  else
  begin
    // Abrir tela para alteração de dados do produto
    Application.CreateForm(TfrmCadProdutos, frmCadProdutos);
    idProduto := qListagemProdutos.FieldByName('IDPRODUTO').AsInteger;
    frmCadProdutos.ShowModal;
  end;
end;

procedure TfrmListagemProdutos.exibirProdutos();
begin
  qListagemProdutos.Close;
  qListagemProdutos.Sql.Clear;
  qListagemProdutos.Sql.Text :=
    'SELECT * FROM PRODUTO ORDER BY DESCRICAO';
  qListagemProdutos.Open;
end;

procedure TfrmListagemProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmListagemProdutos := nil;
  Action := caFree;
end;

procedure TfrmListagemProdutos.FormShow(Sender: TObject);
begin
  exibirProdutos();
end;

end.
