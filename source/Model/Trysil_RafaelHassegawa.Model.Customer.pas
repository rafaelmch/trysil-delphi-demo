unit Trysil_RafaelHassegawa.Model.Customer;

{$WARN UNKNOWN_CUSTOM_ATTRIBUTE ERROR}

interface

uses
  System.Classes,
  System.SysUtils,
  Trysil.Types,
  Trysil.Attributes,
  Trysil.Filter.Expression,
  Trysil.Validation.Attributes;

type

{ TCustomer }

  [TTable('CLIENTE')]
  //[TSequence('IDCLIENTE')]
  [TSequence('RDB$2')]
  TCustomer = class
  strict private
    [TPrimaryKey]
    [TColumn('IDCLIENTE')]
    FID: TTPrimaryKey;

    [TRequired]
    [TMaxLength(120)]
    [TColumn('NOMECLIENTE')]
    FCustomerName: String;

    [TMaxLength(150)]
    [TColumn('EMAIL')]
    FEMAIL: TTNullable<String>;

    [TVersionColumn]
    [TColumn('VersionID')]
    FVersionID: TTVersion;
  public
    property ID: TTPrimaryKey read FID;
    property CustomerName: String read FCustomerName write FCustomerName;
    property EMAIL: TTNullable<String> read FEMAIL write FEMAIL;
    property VersionID: TTVersion read FVersionID;
  end;

{ TCustomerProperties }

  TCustomerProperties = record
  public
    ID: TTProperty;
    CustomerName: TTProperty;
    EMAIL: TTProperty;

    class function Create: TCustomerProperties; static;
  end;

implementation

{ TCustomerProperties }

class function TCustomerProperties.Create: TCustomerProperties;
begin
  result.ID := TTProperty.Create('IDCLIENTE');
  result.CustomerName := TTProperty.Create('NOMECLIENTE');
  result.EMAIL := TTProperty.Create('EMAIL');
end;

end.
