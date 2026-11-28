unit uRelatorioPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, ppProd, ppClass,
  ppReport, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, ppComm,
  ppRelatv, ppDB, ppDBPipe, ppBands, ppCache, ppDesignLayer, ppParameter,
  ppCtrls, ppPrnabl;

type
  TfrmRelatorioPedido = class(TForm)
    ppDBPipeline1: TppDBPipeline;
    qRelatorioPedido: TFDQuery;
    dsqRelatorioPedido: TDataSource;
    ppRelatorioPedido: TppReport;
    ppParameterList1: TppParameterList;
    ppDesignLayers1: TppDesignLayers;
    ppDesignLayer1: TppDesignLayer;
    ppHeaderBand1: TppHeaderBand;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppLabel1: TppLabel;
    ppDBText1: TppDBText;
    ppLabel2: TppLabel;
    ppDBText2: TppDBText;
    ppLabel3: TppLabel;
    ppDBText3: TppDBText;
    ppLabel4: TppLabel;
    ppDBText4: TppDBText;
    ppLabel5: TppLabel;
    ppDBText5: TppDBText;
    ppLabel6: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel9: TppLabel;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppLabel10: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppLine1: TppLine;
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ImprimirPedido(AIdVenda: Integer);
    procedure ExportarPedidoPDF(AIdVenda: Integer; const AArquivo: string);
  end;

var
  frmRelatorioPedido: TfrmRelatorioPedido;

implementation

{$R *.dfm}

uses
  Main;

procedure TfrmRelatorioPedido.ImprimirPedido(AIdVenda: Integer);
begin
  qRelatorioPedido.Close;

  qRelatorioPedido
    .ParamByName('IDVENDA').AsInteger := AIdVenda;

  qRelatorioPedido.Open;

  ppRelatorioPedido.Print;
end;

procedure TfrmRelatorioPedido.ExportarPedidoPDF(
  AIdVenda: Integer;
  const AArquivo: string);
begin
  qRelatorioPedido.Close;
  qRelatorioPedido
    .ParamByName('IDVENDA').AsInteger := AIdVenda;
  qRelatorioPedido.Open;

  ppRelatorioPedido.AllowPrintToFile := True;
  ppRelatorioPedido.DeviceType := 'PDF';
  ppRelatorioPedido.TextFileName := AArquivo;
  ppRelatorioPedido.ShowPrintDialog := False;

  ppRelatorioPedido.Print;
end;

end.
