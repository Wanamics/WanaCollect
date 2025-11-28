namespace WanaShipping.WanaShipping;

using Microsoft.Sales.History;

page 87124 "WanaCollect Put-Away"
{
    ApplicationArea = All;
    Caption = 'Click & Collect Put-Away';
    PageType = List;
    SourceTable = "WanaCollect Put-Away Buffer";
    UsageCategory = Tasks;
    Permissions = TableData "Sales Shipment Header" = rm;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Shipment No."; Rec."Shipment No.")
                {
                    ExtendedDatatype = Barcode;
                    ToolTip = 'Specifies the value of the Shipment No. field.', Comment = '%';
                    trigger OnLookup(var Text: Text) ReturnValue: Boolean
                    begin
                        ReturnValue := Page.RunModal(0, SalesShipmentHeader) = Action::LookupOK;
                        Text := SalesShipmentHeader."No.";
                    end;

                    trigger OnValidate()
                    begin
                        SalesShipmentHeader.Get(Rec."Shipment No.");
                    end;
                }
                field("Shelf No."; Rec."Shelf No.")
                {
                    ExtendedDatatype = Barcode;
                    ToolTip = 'Specifies the value of the Shelf No. field.', Comment = '%';
                    trigger OnValidate()
                    begin
                        // if Rec."Shelf No." = '' then
                        //     exit;
                        SalesShipmentHeader.Validate("wan Shelf No.", Rec."Shelf No.");
                        SalesShipmentHeader.Modify(true);
                    end;
                }
                field(OrderNo; SalesShipmentHeader."Order No.")
                {
                    Caption = 'Order No.';
                    Editable = false;
                }
                field(ExternalDocumentNo; SalesShipmentHeader."External Document No.")
                {
                    Caption = 'External Document No.';
                    Editable = false;
                }
                field(PostingDate; SalesShipmentHeader."Posting Date")
                {
                    Editable = false;
                    Caption = 'Posting Date';
                }
                field(SelltoContact; SalesShipmentHeader."Sell-to Contact")
                {
                    Caption = 'Sell-to Contact';
                    Editable = false;
                }
            }
        }
    }
    var
        SalesShipmentHeader: record "Sales Shipment Header";
        ClickCollectEmployee: record "WanaCollect Employee";
        EntryNo: Integer;

    trigger OnOpenPage()
    begin
        ClickCollectEmployee.Get(UserId);
        SalesShipmentHeader.SetRange("Shipping Agent Code", ClickCollectEmployee."Shipping Agent Code");
        SalesShipmentHeader.SetRange("Shipping Agent Service Code", ClickCollectEmployee."Shipping Agent Service Code");
        SalesShipmentHeader.SetRange("wan Delivered", false);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SalesShipmentHeader.Init();
        EntryNo += 1;
        Rec."Entry No." := EntryNo;
    end;
}
