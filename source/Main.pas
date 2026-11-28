unit Main;

{
Rafael Hassegawa - Teste prático CartSys
22/09/2026
rafaelmch@gmail.com
(31)99906-1873
}

interface

uses
  ShellApi,
  WinSock,
  System.IniFiles,
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  System.Actions,
  Vcl.ActnList,
  System.ImageList,
  Vcl.ImgList,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.Phys.FB,
  FireDAC.Phys.FBDef,
  FireDAC.VCLUI.Wait,
  FireDAC.ConsoleUI.Wait,
  Data.DB,
  FireDAC.Comp.Client, FireDAC.Phys.IB, FireDAC.Phys.IBDef, Vcl.Imaging.pngimage,
  Vcl.Buttons, FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf,
  FireDAC.DApt, FireDAC.Comp.DataSet, IdContext, IdCustomHTTPServer,
  IdBaseComponent, IdComponent, IdCustomTCPServer, IdHTTPServer,
  IdGlobal, System.JSON, IdCTypes, IdSSLOpenSSLHeaders, IdIOHandler,
  IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, IdMessage,
  IdTCPConnection, IdTCPClient, IdExplicitTLSClientServerBase, IdMessageClient,
  IdSMTPBase, IdSMTP, IdAttachmentFile, System.IOUtils, uTrysilReadOnly;

type
  TfrmMain = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnDEVHassegawa: TPanel;
    PanelWorkArea: TPanel;
    Label1: TLabel;
    panelInfo: TPanel;
    panelDev: TPanel;
    timerData: TTimer;
    Panel4: TPanel;
    imgHassegawa: TImage;
    qConexao: TFDConnection;
    Button1: TButton;
    btnCadProdutos: TBitBtn;
    btnCadClientes: TBitBtn;
    btnCadastrarVenda: TBitBtn;
    lblDataHora: TLabel;
    qGeral: TFDQuery;
    dsqGeral: TDataSource;
    btnListagemClientes: TBitBtn;
    btnListagemProdutos: TBitBtn;
    btnListagemVendas: TBitBtn;
    IdHTTPServer: TIdHTTPServer;
    IdSMTP: TIdSMTP;
    IdMessage: TIdMessage;
    IdSSL: TIdSSLIOHandlerSocketOpenSSL;
    btnTrysil: TBitBtn;
    btnTrysilReadOnly: TBitBtn;
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
    procedure timerDataTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
    procedure btnCadProdutosClick(Sender: TObject);
    procedure btnCadClientesClick(Sender: TObject);
    procedure btnCadastrarVendaClick(Sender: TObject);
    procedure btnListagemClientesClick(Sender: TObject);
    procedure btnListagemProdutosClick(Sender: TObject);
    procedure btnListagemVendasClick(Sender: TObject);
    procedure IdHTTPServerCommandGet(AContext: TIdContext;
      ARequestInfo: TIdHTTPRequestInfo; AResponseInfo: TIdHTTPResponseInfo);
    procedure btnTrysilClick(Sender: TObject);
    procedure btnTrysilReadOnlyClick(Sender: TObject);
  private
    { Private declarations }
    procedure ConectarBanco;
    procedure EnviarEmailPedido(
      const ADestinatario, AArquivoPDF: string;
      AIdVenda: Integer
    );
    function ObterEmailCliente(AIdVenda: Integer): string;
    function ExtrairIdVenda(const AJSON: string): Integer;
    procedure ProcessarQuitacao(AIdVenda: Integer);
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

uses
  uCadProdutos,
  uCadClientes,
  uVenda,
  uListagemClientes,
  uListagemProdutos,
  uListagemVendas,
  uRelatorioPedido,
  Trysil.Exceptions,
  Trysil.Context,
  Trysil.Data,
  Trysil.Data.FireDAC.FirebirdSQL,
  Trysil.Generics.Collections,
  Trysil_RafaelHassegawa.Model.Customer;

procedure TfrmMain.btnCadProdutosClick(Sender: TObject);
begin
  frmCadProdutos := TfrmCadProdutos.Create(Self);
  try
    frmCadProdutos.ShowModal;
  finally
    FreeAndNil(frmCadProdutos);
  end;
end;

procedure TfrmMain.btnCadClientesClick(Sender: TObject);
begin
  frmCadClientes := TfrmCadClientes.Create(Self);
  try
    frmCadClientes.ShowModal;
  finally
    FreeAndNil(frmCadClientes);
  end;
end;

procedure TfrmMain.btnCadastrarVendaClick(Sender: TObject);
begin
  FrmVenda := TFrmVenda.Create(Self);
  try
    FrmVenda.ShowModal;
  finally
    FreeAndNil(FrmVenda);
  end;
end;

procedure TfrmMain.btnListagemClientesClick(Sender: TObject);
begin
  // listagem de clientes cadastrados
  frmListagemClientes := TfrmListagemClientes.Create(Self);
  try
    frmListagemClientes.ShowModal;
  finally
    FreeAndNil(frmListagemClientes);
  end;
end;

procedure TfrmMain.btnListagemProdutosClick(Sender: TObject);
begin
  frmListagemProdutos := TfrmListagemProdutos.Create(Self);
  try
    frmListagemProdutos.ShowModal;
  finally
    FreeAndNil(frmListagemProdutos);
  end;
end;

procedure TfrmMain.btnListagemVendasClick(Sender: TObject);
begin
  frmListagemVendas := TfrmListagemVendas.Create(Self);
  try
    frmListagemVendas.ShowModal;
  finally
    FreeAndNil(frmListagemVendas);
  end;
end;

procedure TfrmMain.btnTrysilClick(Sender: TObject);
var
  ConnectionA, ConnectionB: TTConnection;
  ContextA, ContextB: TTContext;
  CustomerA, CustomerB: TCustomer;
begin
  ConnectionA := TTFirebirdSQLConnection.Create('CartSysTrysil');
  try
    ConnectionB := TTFirebirdSQLConnection.Create('CartSysTrysil');
    try
      ContextA := TTContext.Create(ConnectionA);
      try
        ContextB := TTContext.Create(ConnectionB);
        try
          CustomerA := ContextA.Get<TCustomer>(38);
          try
            if not Assigned(CustomerA) then
              raise Exception.Create('Customer 38 was not found.');

            CustomerB := ContextB.Get<TCustomer>(38);
            try
              if not Assigned(CustomerB) then
                raise Exception.Create('Customer 38 was not found.');

              CustomerA.CustomerName := 'Updated by Context A';
              ContextA.Update<TCustomer>(CustomerA);

              ShowMessage(Format('Context A saved. VersionID=%d',
                [CustomerA.VersionID]));

              CustomerB.CustomerName := 'Stale update from Context B';
              try
                ContextB.Update<TCustomer>(CustomerB);
                ShowMessage('The stale update unexpectedly succeeded.');
              except
                on E: ETConcurrentUpdateException do
                  ShowMessage('Context B update was rejected: ' + E.Message);
                on E: Exception do
                  raise;
              end;
            finally
              if Assigned(CustomerB) then
                ContextB.FreeEntity<TCustomer>(CustomerB);
            end;
          finally
            if Assigned(CustomerA) then
              ContextA.FreeEntity<TCustomer>(CustomerA);
          end;
        finally
          ContextB.Free;
        end;
      finally
        ContextA.Free;
      end;
    finally
      ConnectionB.Free;
    end;
  finally
    ConnectionA.Free;
  end;
end;

procedure TfrmMain.btnTrysilReadOnlyClick(Sender: TObject);
begin
  frmTrysilReadOnly := TfrmTrysilReadOnly.Create(Self);
  try
    frmTrysilReadOnly.CustomerCount.Caption := '';
    frmTrysilReadOnly.CustomerCount.Visible := false;
    frmTrysilReadOnly.ShowModal;
  finally
    FreeAndNil(frmTrysilReadOnly);
  end;
end;

procedure TfrmMain.Button1Click(Sender: TObject);
begin
  //informações DEV - Rafael Hassegawa
  ShellExecute(Handle,'open',PCHAR('https://www.linkedin.com/in/rafael-hassegawa-5462a943/'), PChar(''), PChar(''), SW_SHOWNORMAL);
end;

procedure TfrmMain.FormActivate(Sender: TObject);
begin
  //exibir data e hora
  lblDataHora.Caption := TimeToStr(time);
end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmMain := nil;
  Action := caFree;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  // conectar ao banco de dados
  try
    ConectarBanco;
  except
    on E: Exception do
    begin
      MessageDlg(
        'Database connection error:' + sLineBreak +
        E.Message,
        mtError,
        [mbOK],
        0
      );

      Application.Terminate;
      Exit;
    end;
  end;

  // Inicializa o endpoint REST utilizado pelo módulo Financeiro
  IdHTTPServer.Active := True;
end;

procedure TfrmMain.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
     perform(WM_NEXTDLGCTL,0,0);
end;

// REST handler
procedure TfrmMain.IdHTTPServerCommandGet(
  AContext: TIdContext;
  ARequestInfo: TIdHTTPRequestInfo;
  AResponseInfo: TIdHTTPResponseInfo);
var
  Corpo: string;
  IdVenda: Integer;
begin
  AResponseInfo.ContentType := 'application/json';
  AResponseInfo.CharSet := 'utf-8';

  try
    if not SameText(ARequestInfo.Command, 'POST') or
       not SameText(ARequestInfo.Document, '/api/vendas/quitacao') then
    begin
      AResponseInfo.ResponseNo := 404;
      AResponseInfo.ContentText :=
        '{"sucesso":false,"mensagem":"Endpoint nao encontrado"}';
      Exit;
    end;

    if not Assigned(ARequestInfo.PostStream) then
      raise Exception.Create('Corpo da requisição não informado.');

    ARequestInfo.PostStream.Position := 0;

    Corpo := ReadStringFromStream(
      ARequestInfo.PostStream,
      -1,
      IndyTextEncoding_UTF8
    );

    IdVenda := ExtrairIdVenda(Corpo);

    ProcessarQuitacao(IdVenda);

    AResponseInfo.ResponseNo := 200;
    AResponseInfo.ContentText :=
      '{"sucesso":true,"mensagem":"Quitacao processada com sucesso"}';

  except
    on E: Exception do
    begin
      AResponseInfo.ResponseNo := 500;
      AResponseInfo.ContentText :=
        '{"sucesso":false,"mensagem":"' +
        StringReplace(E.Message, '"', '\"', [rfReplaceAll]) +
        '"}';
    end;
  end;
end;

procedure TfrmMain.timerDataTimer(Sender: TObject);
begin
  //exibir dia + data e hora
  lblDataHora.Caption := UpperCase(FormatDateTime('dddd', Date)) + ', ' + FormatDateTime('dd', Date) +
    ' de ' + FormatDateTime('mmmm', Date) + ' de ' + FormatDateTime('yyyy', Date) + ' ' +
    TimeToStr(time);
end;

procedure TfrmMain.ConectarBanco;
var
  Ini: TIniFile;
  Params: TStringList;
  IniPath: string;
  DatabasePath: string;
begin
  IniPath := TPath.Combine(ExtractFilePath(ParamStr(0)), 'Trysil.ini');

  if not FileExists(IniPath) then
    raise Exception.Create('Configuration file not found: ' + IniPath);

  Ini := TIniFile.Create(IniPath);
  Params := TStringList.Create;
  try
    DatabasePath := Ini.ReadString('Database', 'Database', '');

    if DatabasePath = '' then
      raise Exception.Create('Database path is missing from Trysil.ini.');

    if not TPath.IsPathRooted(DatabasePath) then
      DatabasePath := TPath.GetFullPath(
        TPath.Combine(ExtractFilePath(IniPath), DatabasePath));

    Params.Values['Server'] :=
      Ini.ReadString('Database', 'Server', '127.0.0.1');
    Params.Values['Port'] :=
      Ini.ReadString('Database', 'Port', '3050');
    Params.Values['Protocol'] :=
      Ini.ReadString('Database', 'Protocol', 'TCPIP');
    Params.Values['Database'] := DatabasePath;

    // The Trysil connection parameter is User_Name, even though
    // the INI setting is named UserName.
    Params.Values['User_Name'] :=
      Ini.ReadString('Database', 'UserName', 'SYSDBA');
    Params.Values['Password'] :=
      Ini.ReadString('Database', 'Password', '');
    Params.Values['CharacterSet'] :=
      Ini.ReadString('Database', 'CharacterSet', 'UTF8');

    TTFirebirdSQLConnection.RegisterConnection('CartSysTrysil', Params);
  finally
    Params.Free;
    Ini.Free;
  end;
end;

procedure TfrmMain.EnviarEmailPedido(
  const ADestinatario, AArquivoPDF: string;
  AIdVenda: Integer);
var
  Ini: TIniFile;
  CaminhoIni: string;
begin
  CaminhoIni := ExtractFilePath(Application.ExeName) + 'config.ini';

  Ini := TIniFile.Create(CaminhoIni);
  try
    IdSMTP.Disconnect;

    IdSMTP.Host :=
      Ini.ReadString('Email', 'SMTP', 'smtp.gmail.com');

    IdSMTP.Port :=
      Ini.ReadInteger('Email', 'Port', 587);

    IdSMTP.Username :=
      Ini.ReadString('Email', 'Username', '');

    IdSMTP.Password :=
      Ini.ReadString('Email', 'Password', '');

    IdSSL.SSLOptions.Method := sslvTLSv1_2;

    IdSMTP.IOHandler := IdSSL;
    IdSMTP.UseTLS := utUseExplicitTLS;

    IdMessage.Clear;
    IdMessage.From.Address :=
      Ini.ReadString('Email', 'From', '');

    IdMessage.From.Name := 'CartSys';

    IdMessage.Recipients.EmailAddresses := ADestinatario;

    IdMessage.Subject :=
      'CartSys - Confirmação do Pedido ' + AIdVenda.ToString;

    IdMessage.Body.Text :=
      'Olá,' + sLineBreak + sLineBreak +
      'A venda ' + AIdVenda.ToString +
      ' foi quitada com sucesso.' + sLineBreak +
      'Segue em anexo a confirmação do pedido.' + sLineBreak +
      sLineBreak +
      'CartSys';

    // verificar se o PDF existe
    if not FileExists(AArquivoPDF) then
      raise Exception.CreateFmt(
        'Arquivo PDF não encontrado: %s',
        [AArquivoPDF]
      );

    TIdAttachmentFile.Create(
      IdMessage.MessageParts,
      AArquivoPDF
    );

    IdSMTP.Connect;
    try
      IdSMTP.Send(IdMessage);
    finally
      IdSMTP.Disconnect;
    end;
  finally
    Ini.Free;
  end;
end;

function TfrmMain.ObterEmailCliente(AIdVenda: Integer): string;
var
  Qry: TFDQuery;
begin
  Result := '';

  Qry := TFDQuery.Create(nil);
  try
    Qry.Connection := qConexao;

    Qry.SQL.Text :=
      'SELECT C.EMAIL ' +
      'FROM VENDA V ' +
      'INNER JOIN CLIENTE C ON C.IDCLIENTE = V.IDCLIENTE ' +
      'WHERE V.IDVENDA = :IDVENDA';

    Qry.ParamByName('IDVENDA').AsInteger := AIdVenda;
    Qry.Open;

    if not Qry.IsEmpty then
      Result := Trim(Qry.FieldByName('EMAIL').AsString);
  finally
    Qry.Free;
  end;
end;

// buscar o ID da venda
function TfrmMain.ExtrairIdVenda(const AJSON: string): Integer;
var
  JSON: TJSONObject;
begin
  JSON := TJSONObject.ParseJSONValue(AJSON) as TJSONObject;
  try
    if not Assigned(JSON) then
      raise Exception.Create('JSON inválido recebido pelo Financeiro.');

    if not JSON.TryGetValue<Integer>('idVenda', Result) then
      raise Exception.Create('ID da venda não informado.');
  finally
    JSON.Free;
  end;
end;

// processar quitação da venda
procedure TfrmMain.ProcessarQuitacao(AIdVenda: Integer);
var
  CaminhoPDF: string;
  EmailCliente: string;
begin
  CaminhoPDF :=
    ExtractFilePath(Application.ExeName) +
    Format('Pedido_%d.pdf', [AIdVenda]);

  frmRelatorioPedido := TfrmRelatorioPedido.Create(nil);
  try
    frmRelatorioPedido.ExportarPedidoPDF(
      AIdVenda,
      CaminhoPDF
    );
  finally
    FreeAndNil(frmRelatorioPedido);
  end;

  EmailCliente := ObterEmailCliente(AIdVenda);

  if EmailCliente = '' then
    raise Exception.CreateFmt(
      'Cliente da venda %d não possui e-mail cadastrado.',
      [AIdVenda]
    );

  EnviarEmailPedido(
    EmailCliente,
    CaminhoPDF,
    AIdVenda
  );
end;

end.
