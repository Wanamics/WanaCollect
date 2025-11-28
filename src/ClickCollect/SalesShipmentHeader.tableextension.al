tableextension 87122 "Sales Shipment Header" extends "Sales Shipment Header"
{
    fields
    {
        field(87120; "wan Shelf No."; Code[10])
        {
            Caption = 'Shelf No.';
            DataClassification = ToBeClassified;
        }
        field(87121; "wan Delivered"; Boolean)
        {
            Caption = 'Delivered';
            DataClassification = ToBeClassified;
        }
        field(87122; "wan Delivery Date Time"; DateTime)
        {
            Caption = 'Delivery Date Time';
            DataClassification = ToBeClassified;
        }
        field(87123; "wan Delivered by Resource No."; Code[20])
        {
            Caption = 'Delivered by Resource No.';
            DataClassification = ToBeClassified;
            TableRelation = Resource;
        }
    }
    keys
    {
        key(_WMS; "wan Delivered") { }
    }

    procedure GetExternalDocumentNo(pIndex: Integer) ReturnValue: Text
    var
        Handled: Boolean;
        String: Text;
        Strings: List of [Text];
        i: Integer;
    begin
        OnBeforeGetExternalDocumentNo(Rec, pIndex, ReturnValue, Handled);
        if Handled then
            exit;
        if "External Document No." = '' then
            exit;
        String := "External Document No.";
        for i := 1 to StrLen(String) do
            if not (String[i] in ['A' .. 'Z', '0' .. '9', '/']) then
                String[i] := '/';
        Strings := String.Split('/');
        exit(Strings.Get(pIndex));
    end;

    [BusinessEvent(false)]
    local procedure OnBeforeGetExternalDocumentNo(Rec: Record "Sales Shipment Header"; Index: Integer; var ReturnValue: Text; var Handled: Boolean)
    begin
    end;
}
