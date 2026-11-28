unit uCadClientes;

{
Rafael Hassegawa - Teste prático CartSys
22/09/2026
rafaelmch@gmail.com
(31)99906-1873
}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.Mask,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids, Data.FMTBcd, Data.SqlExpr;

type
  TfrmCadClientes = class(TForm)
    Panel1: TPanel;
    btnSair: TButton;
    btnSalvar: TButton;
    qQueryGeral: TFDQuery;
    dsqGeral: TDataSource;
    DataSet: TSQLDataSet;
    qCliente: TFDQuery;
    Panel3: TPanel;
    Label15: TLabel;
    Label16: TLabel;
    qClienteIDCLIENTE: TIntegerField;
    qClienteNOMECLIENTE: TStringField;
    dbeIdCliente: TDBEdit;
    dsqCliente: TDataSource;
    qClienteEMAIL: TStringField;
    Label1: TLabel;
    dbeEmail: TDBEdit;
    dbeNomeCliente: TDBEdit;
    btnNovo: TButton;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCadClientes: TfrmCadClientes;

implementation

{$R *.dfm}

uses
  Main,
  uListagemClientes;

procedure TfrmCadClientes.btnNovoClick(Sender: TObject);
begin
  if not qCliente.Active then
    qCliente.Open;

  if qCliente.State in [dsInsert, dsEdit] then
    qCliente.Cancel;

  qCliente.Append;

  btnNovo.Enabled := false;
  dbeNomeCliente.SetFocus;
end;

procedure TfrmCadClientes.btnSairClick(Sender: TObject);
begin
  frmCadClientes.Close;
end;

procedure TfrmCadClientes.btnSalvarClick(Sender: TObject);
begin
  // nome do cliente é campo obrigatório
  if trim(dbeNomeCliente.Text) = '' then
  begin
    ShowMessage('Please enter the customer name.');
    dbeNomeCliente.SetFocus;
    Exit;
  end;

  // Alteração de cadastro
  if Assigned(frmListagemClientes) then
  begin
    qCliente.Post;
    frmListagemClientes.qListagemClientes.Close;
    frmListagemClientes.qListagemClientes.Sql.Clear;
    frmListagemClientes.qListagemClientes.Sql.Text :=
      'SELECT * FROM CLIENTE ORDER BY NOMECLIENTE';
    frmListagemClientes.qListagemClientes.Open;
  end
  else
  begin // Inseração de cliente
    qQueryGeral.Close;
    qQueryGeral.SQL.Clear;
    qQueryGeral.SQL.Text :=
      'INSERT INTO CLIENTE (NOMECLIENTE, EMAIL) ' +
      'VALUES (:NOMECLIENTE, :EMAIL) ' +
      'RETURNING IDCLIENTE';

    qQueryGeral.ParamByName('NOMECLIENTE').AsString := dbeNomeCliente.Text;
    qQueryGeral.ParamByName('EMAIL').AsString := dbeEmail.Text;

    qQueryGeral.Open;
    dbeIdCliente.Text := qQueryGeral.FieldByName('IDCLIENTE').AsString
  end;

  btnNovo.Enabled := true;
end;

procedure TfrmCadClientes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  frmCadClientes := nil;
  Action := caFree;
end;

procedure TfrmCadClientes.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //pular campo com o ENTER
  if key = #13 then
  begin
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmCadClientes.FormShow(Sender: TObject);
begin
  if Assigned(frmListagemClientes) then
  begin
    // ALTERAÇÃO
    qCliente.Close;
    qCliente.SQL.Clear;
    qCliente.SQL.Text :=
      'SELECT * FROM CLIENTE ' +
      'WHERE IDCLIENTE = :IDCLIENTE';

    qCliente.ParamByName('IDCLIENTE').AsInteger :=
      frmListagemClientes.idCliente;

    qCliente.Open;
    qCliente.Edit;

    dbeNomeCliente.SetFocus;
  end
  else
  begin
    // INCLUSÃO
    qCliente.Close;
    qCliente.SQL.Clear;
    qCliente.SQL.Text :=
      'SELECT * FROM CLIENTE';

    qCliente.Open;
    qCliente.Append;

    dbeNomeCliente.SetFocus;
  end;
  btnNovo.Enabled := false;
end;

end.
