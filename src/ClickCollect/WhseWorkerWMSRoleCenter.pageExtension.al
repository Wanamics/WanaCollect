pageextension 87129 "Whse. Worker WMS Role Center" extends "Whse. Worker WMS Role Center"
{
    layout
    {
        addbefore("User Tasks Activities")
        {
            part(WanaCollectActivities; "WanaCollect Activities")
            {
                ApplicationArea = All;
            }
        }
    }
}
