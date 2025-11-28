table 87124 "WanaCollect Put-Away Buffer"
{
    Caption = 'Click & Collect Put-Away';
    DataClassification = ToBeClassified;
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Shipment No.';
            DataClassification = SystemMetadata;
        }
        field(2; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            TableRelation = "Sales Shipment Header" where("wan Delivered" = const(false));
        }
        field(3; "Shelf No."; Code[10])
        {
            Caption = 'Shelf No.';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
    // trigger OnInsert()
    // begin
    //     EntryNo += 1;
    //     Rec."Entry No." := EntryNo;
    // end;

    var
        EntryNo: Integer;

}
