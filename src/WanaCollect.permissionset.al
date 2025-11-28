permissionset 87120 "WanaCollect"
{
    Caption = 'WanaCollect Click & Collect';
    Assignable = true;
    Permissions = tabledata "WanaCollect Employee" = R,
        table "WanaCollect Employee" = X,
        report "WanaCollect Shipments" = X,
        page "WanaCollect Employees" = X,
        page "WanaCollect Shipments" = X,
        tabledata "WanaCollect Put-Away Buffer" = RIMD,
        table "WanaCollect Put-Away Buffer" = X,
        report "WanaCollect Label" = X,
        // page "wan APIV2 - Sales Shipments" = X,
        page "WanaCollect Activities" = X,
        page "WanaCollect API" = X,
        page "WanaCollect Put-Away" = X;
}