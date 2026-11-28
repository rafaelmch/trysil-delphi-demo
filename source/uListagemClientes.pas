unit uListagemClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.StdCtrls;

type
  TfrmListagemClientes = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    gridListagemClientes: TDBGrid;
    qListagemClientes: TFDQuery;
    dsqListagemClientes: TDataSource;
    qListagemClientesIDCLIENTE: TIntegerField;
    qListagemClientesNOMECLIENTE: TStringField;
    qListagemClientesEMAIL: TStringField;
    btnAlterar: TButton;
    btnExcluir: TButton;
    btnSair: TButton;
    qGeral: TFDQuery;
    dsqGeral: TDataSource;
    Label1: TLabel;
    edNomeCliente: TEdit;
    btnPesquisar: TButton;
    mtTrysilCustomers: TFDMemTable;
    procedure FormShow(Sender: TObject);
    procedure gridListagemClientesDblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSairClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
  private
    { Private declarations }
    procedure exibirClientes();
  public
    { Public declarations }
    idCliente : Integer;
  end;

var
  frmListagemClientes: TfrmListagemClientes;

implementation

{$R *.dfm}

uses
  Main,
  uCadClientes,
  uVenda;

procedure TfrmListagemClientes.btnAlterarClick(Sender: TObject);
begin
  gridListagemClientesDblClick(Sender);
end;

procedure TfrmListagemClientes.btnExcluirClick(Sender: TObject);
var
  lidCliente: Integer;
begin
  if qListagemClientes.IsEmpty then
  begin
    ShowMessage('Select a customer to delete.');
    Exit;
  end;

  lidCliente :=
    qListagemClientes.FieldByName('IDCLIENTE').AsInteger;

  if MessageDlg(
       'Are you sure you want to delete this customer and all associated sales?',
       mtConfirmation,
       [mbYes, mbNo],
       0
     ) <> mrYes then
    Exit;

  // Excluir primeiro os itens das vendas do cliente
  qGeral.Close;
  qGeral.SQL.Clear;
  qGeral.SQL.Text :=
    'DELETE FROM VENDAITEM ' +
    'WHERE IDVENDA IN ' +
    '(SELECT IDVENDA FROM VENDA WHERE IDCLIENTE = :IDCLIENTE)';

  qGeral.ParamByName('IDCLIENTE').AsInteger := lidCliente;
  qGeral.ExecSQL;

  // Excluir as vendas do cliente
  qGeral.Close;
  qGeral.SQL.Clear;
  qGeral.SQL.Text :=
    'DELETE FROM VENDA WHERE IDCLIENTE = :IDCLIENTE';

  qGeral.ParamByName('IDCLIENTE').AsInteger := lidCliente;
  qGeral.ExecSQL;

  // Finalmente excluir o cliente
  qGeral.Close;
  qGeral.SQL.Clear;
  qGeral.SQL.Text :=
    'DELETE FROM CLIENTE WHERE IDCLIENTE = :IDCLIENTE';

  qGeral.ParamByName('IDCLIENTE').AsInteger := lidCliente;
  qGeral.ExecSQL;

  exibirClientes;

  ShowMessage('Customer deleted successfully!');
end;

procedure TfrmListagemClientes.btnPesquisarClick(Sender: TObject);
var
  sNomeCliente : String;
begin
  // localizar cliente
  sNomeCliente := Trim(edNomeCliente.Text);


  qListagemClientes.Close;
  qListagemClientes.SQL.Text :=
    'SELECT * FROM CLIENTE ' +
    'WHERE NOMECLIENTE LIKE :NomeCliente';

  qListagemClientes.ParamByName('NomeCliente').AsString :=
    '%' + sNomeCliente + '%';

  qListagemClientes.Open;
end;

procedure TfrmListagemClientes.btnSairClick(Sender: TObject);
begin
  frmListagemClientes.Close;
end;

procedure TfrmListagemClientes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmListagemClientes := nil;
  Action := caFree;
end;

procedure TfrmListagemClientes.FormShow(Sender: TObject);
begin
  exibirClientes();
end;

procedure TfrmListagemClientes.gridListagemClientesDblClick(Sender: TObject);
begin
  // chamada pela tela de vendas
  if Assigned(frmVenda) then
  begin
    frmVenda.dbeIdCliente.Text := qListagemClientes.FieldByName('IDCLIENTE').AsString;
    frmVenda.edNomeCliente.Text := qListagemClientes.FieldByName('NOMECLIENTE').AsString;
    frmListagemClientes.Close;
  end
  else
  begin
    // Abrir tela para alteração de dados do clientes
    Application.CreateForm(TfrmCadClientes, frmCadClientes);
    idCliente := qListagemClientes.FieldByName('IDCLIENTE').AsInteger;
    frmCadClientes.ShowModal;
  end;
end;

procedure TfrmListagemClientes.exibirClientes();
begin
  frmListagemClientes.qListagemClientes.Close;
  frmListagemClientes.qListagemClientes.Sql.Clear;
  frmListagemClientes.qListagemClientes.Sql.Text :=
    'SELECT * FROM CLIENTE ORDER BY NOMECLIENTE';
  frmListagemClientes.qListagemClientes.Open;
end;

end.
