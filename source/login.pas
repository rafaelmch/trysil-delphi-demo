unit login;

{
Rafael Hassegawa - Trysil presentation
03/11/2026
rafaelmch@gmail.com
(31)99906-1873
}

interface

uses
  System.IniFiles,
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmLogin = class(TForm)
    PanelWorkArea: TPanel;
    Panel1: TPanel;
    btnConfirma: TButton;
    btnCancelar: TButton;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    txtLogin: TEdit;
    txtSenha: TEdit;
    Label3: TLabel;
    procedure btnConfirmaClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    FFormActive: TForm;
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;
  gi_idUsuario : Integer;

implementation

{$R *.dfm}

uses Main, uCadProdutos;

procedure TfrmLogin.btnConfirmaClick(Sender: TObject);
begin
  //if txtLogin.Text = 'A' and txtSenha.Text = 'A' then
  if (txtLogin.Text = 'A') and (txtSenha.Text = 'A') then
  begin
    frmMain.ShowModal;
    frmLogin.Hide;
    frmLogin.Close;
  end
  else
  begin
     //Não encontrou o usuário cadastrado no banco, ou os dados informados estão errados
     ShowMessage('Invalid username or password. Please try again.');
     txtLogin.Text := '';
     txtSenha.Text := '';
     try
        txtLogin.SetFocus;
     except

     end;
  end;
end;

procedure TfrmLogin.btnCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  frmLogin := nil;
  Action := caFree;
end;

procedure TfrmLogin.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //pular para o próximo campo com o ENTER
  if Key = VK_RETURN then
     perform(WM_NEXTDLGCTL,0,0);
end;

procedure TfrmLogin.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //pular campo com o ENTER
  if key = #13 then
  begin
    Key:= #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
end;

procedure TfrmLogin.FormShow(Sender: TObject);
begin
  try
    txtLogin.SetFocus;
  except

  end;
end;

end.
