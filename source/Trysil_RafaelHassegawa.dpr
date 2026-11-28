program Trysil_RafaelHassegawa;

uses
  Vcl.Forms,
  Windows,
  Dialogs,
  SysUtils,
  login in 'login.pas' {frmLogin},
  Main in 'Main.pas' {frmMain},
  uCadClientes in 'uCadClientes.pas' {frmCadClientes},
  uVenda in 'uVenda.pas' {frmVenda},
  uCadProdutos in 'uCadProdutos.pas' {frmCadProdutos},
  uListagemClientes in 'uListagemClientes.pas' {frmListagemClientes},
  uListagemProdutos in 'uListagemProdutos.pas' {frmListagemProdutos},
  uListagemVendas in 'uListagemVendas.pas' {frmListagemVendas},
  uRelatorioPedido in 'uRelatorioPedido.pas' {frmRelatorioPedido},
  uTrysilReadOnly in 'uTrysilReadOnly.pas' {frmTrysilReadOnly},
  Trysil_RafaelHassegawa.Model.Customer in 'Model\Trysil_RafaelHassegawa.Model.Customer.pas';

{$R *.res}

Var
HprevHist : HWND;

//verificar se existe outra cópia do aplicativo abertra
function verificarCopiaAberta() : Boolean;
var
 rtn : Cardinal;
begin
  result := False;
  CreateMutex(nil, False, PWideChar(ExtractFileName(Application.ExeName)));
  rtn := GetLastError;
  if rtn = ERROR_ALREADY_EXISTS then
   result := True;
end;

begin
  //não permitir executar duas cópias do aplicativo ao mesmo tempo
  if verificarCopiaAberta() = true then
  begin
    ShowMessage('Another instance of the application is already running. Close it before continuing.');
    Application.Terminate;
  end
  else
  begin
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
  end;
end.
