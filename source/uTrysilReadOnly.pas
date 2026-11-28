unit uTrysilReadOnly;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Trysil.Context, Trysil.Data, Trysil.Data.FireDAC.FirebirdSQL,
  Trysil.Generics.Collections, Trysil_RafaelHassegawa.Model.Customer, Data.DB,
  Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls,
  Vcl.ExtCtrls;

type
  TfrmTrysilReadOnly = class(TForm)
    dsTrysil: TDataSource;
    mtTrysilCustomers: TFDMemTable;
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    CustomerCount: TLabel;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTrysilReadOnly: TfrmTrysilReadOnly;

implementation

{$R *.dfm}

procedure TfrmTrysilReadOnly.FormShow(Sender: TObject);
var
  Connection: TTConnection;
  Context: TTContext;
  Customers: TTList<TCustomer>;
  Customer: TCustomer;
begin
  if not mtTrysilCustomers.Active then
  begin
    mtTrysilCustomers.FieldDefs.Clear;
    mtTrysilCustomers.FieldDefs.Add('IDCLIENTE', ftInteger);
    mtTrysilCustomers.FieldDefs.Add('NOMECLIENTE', ftString, 120);
    mtTrysilCustomers.FieldDefs.Add('EMAIL', ftString, 150);
    mtTrysilCustomers.CreateDataSet;
  end
  else
    mtTrysilCustomers.EmptyDataSet;

  Connection := TTFirebirdSQLConnection.Create('CartSysTrysil');
  try
    Context := TTContext.Create(Connection);
    try
      Customers := Context.CreateEntityList<TCustomer>;
      try
        Context.SelectAll<TCustomer>(Customers);

        for Customer in Customers do
        begin
          mtTrysilCustomers.Append;
          mtTrysilCustomers.FieldByName('IDCLIENTE').AsInteger :=
            Customer.ID;
          mtTrysilCustomers.FieldByName('NOMECLIENTE').AsString :=
            Customer.CustomerName;

          if Customer.EMAIL.IsNull then
            mtTrysilCustomers.FieldByName('EMAIL').Clear
          else
            mtTrysilCustomers.FieldByName('EMAIL').AsString :=
              Customer.EMAIL.Value;

          mtTrysilCustomers.Post;
        end;
        if Customers.Count > 0 then
        begin
          CustomerCount.Caption := Customers.Count.ToString + ' customers loaded via Trysil';
          CustomerCount.Visible := true;
        end;
      finally
        Customers.Free;
      end;
    finally
      Context.Free;
    end;
  finally
    Connection.Free;
  end;
end;

end.
