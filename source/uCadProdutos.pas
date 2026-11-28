unit uCadProdutos;

{
Rafael Hassegawa - Teste prático CartSys
22/09/2026
rafaelmch@gmail.com
(31)99906-1873
}

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  Vcl.ExtCtrls,
  Data.DB,
  Vcl.StdCtrls,
  Vcl.Mask,
  Vcl.DBCtrls,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Types, REST.Response.Adapter, REST.Client,
  Data.Bind.Components, Data.Bind.ObjectScope, Data.FMTBcd, Data.SqlExpr ;

type
  TfrmCadProdutos = class(TForm)
    Panel1: TPanel;
    btnSair: TButton;
    btnSalvar: TButton;
    Panel3: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    qProduto: TFDQuery;
    qQueryGeral: TFDQuery;
    dsqGeral: TDataSource;
    qProdutoIDPRODUTO: TIntegerField;
    qProdutoDESCRICAO: TStringField;
    qProdutoPRECO: TFMTBCDField;
    dsqProduto: TDataSource;
    dbeIdProduto: TDBEdit;
    dbeDescricaoProduto: TDBEdit;
    Label1: TLabel;
    dbePreco: TDBEdit;
    btnNovo: TButton;
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure dbePrecoExit(Sender: TObject);
  private
    { Private declarations }
    procedure limpaCampos();
  public
    { Public declarations }
  end;

var
  frmCadProdutos: TfrmCadProdutos;

implementation

{$R *.dfm}

uses
  Main,
  login,
  uListagemProdutos;

procedure TfrmCadProdutos.btnNovoClick(Sender: TObject);
begin
  if not qProduto.Active then
    qProduto.Open;

  if qProduto.State in [dsInsert, dsEdit] then
    qProduto.Cancel;

  qProduto.Append;
  btnNovo.Enabled := false;

  dbeDescricaoProduto.SetFocus;
end;

procedure TfrmCadProdutos.btnSairClick(Sender: TObject);
begin
  frmCadProdutos.Close;
end;

procedure TfrmCadProdutos.btnSalvarClick(Sender: TObject);
begin
  // campos Descrição e Preço são obrigatórios
  if trim(dbeDescricaoProduto.Text) = '' then
  begin
    ShowMessage('Please enter product ID.');
    dbeDescricaoProduto.SetFocus;
    Exit;
  end;

  // campos Descrição e Preço são obrigatórios
  if trim(dbePreco.Text) = '' then
  begin
    ShowMessage('Please enter product description');
    dbePreco.SetFocus;
    Exit;
  end;

  // Alteração de cadastro
  if Assigned(frmListagemProdutos) then
  begin
    qProduto.Post;
    frmListagemProdutos.qListagemProdutos.Close;
    frmListagemProdutos.qListagemProdutos.Sql.Clear;
    frmListagemProdutos.qListagemProdutos.Sql.Text :=
      'SELECT * FROM PRODUTO ORDER BY DESCRICAO';
    frmListagemProdutos.qListagemProdutos.Open;
  end
  else
  begin // Inseração de produtos
    qQueryGeral.Close;
    qQueryGeral.SQL.Text :=
      'INSERT INTO PRODUTO (DESCRICAO, PRECO) ' +
      'VALUES (:DESCRICAO, :PRECO) ' +
      'RETURNING IDPRODUTO';

    qQueryGeral.ParamByName('DESCRICAO').AsString := dbeDescricaoProduto.Text;
    qQueryGeral.ParamByName('PRECO').AsCurrency := StrToCurr(dbePreco.Text);

    qQueryGeral.Open;

    dbeIdProduto.Text := qQueryGeral.FieldByName('IDPRODUTO').AsString
  end;
  btnNovo.Enabled := true;
end;

procedure TfrmCadProdutos.dbePrecoExit(Sender: TObject);
var
  lcPreco : Currency;
begin
  if not TryStrToCurr(dbePreco.Text, lcPreco) then
  begin
    ShowMessage('Price has to be greater than zero.');
    dbePreco.SetFocus;
    Exit;
  end;

  if lcPreco < 1 then
  begin
    ShowMessage('Value must be greater than zero.');
    dbePreco.SetFocus;
    Exit;
  end;
end;

procedure TfrmCadProdutos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmCadProdutos := nil;
  Action := caFree;
end;

procedure TfrmCadProdutos.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //pular campo com o ENTER
  if key = #13 then
  begin
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmCadProdutos.FormShow(Sender: TObject);
begin
  if frmListagemProdutos <> nil then
  begin
    // ALTERAÇÃO
    qProduto.Close;
    qProduto.SQL.Clear;
    qProduto.SQL.Text :=
      'SELECT * FROM PRODUTO ' +
      'WHERE IDPRODUTO = :IDPRODUTO';

    qProduto.ParamByName('IDPRODUTO').AsInteger :=
      frmListagemProdutos.idProduto;

    qProduto.Open;
    qProduto.Edit;
    dbeDescricaoProduto.SetFocus;
  end
  else
  begin
    // INCLUSÃO
    qProduto.Close;
    qProduto.SQL.Clear;
    qProduto.SQL.Text :=
      'SELECT * FROM PRODUTO';

    qProduto.Open;
    qProduto.Append;

    dbeDescricaoProduto.SetFocus;
  end;
  btnNovo.Enabled := false;
end;

procedure TfrmCadProdutos.limpaCampos();
begin
  dbeDescricaoProduto.Clear;
  dbePreco.Clear;
end;

end.

