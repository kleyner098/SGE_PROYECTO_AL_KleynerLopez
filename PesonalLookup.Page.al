page 50120 "Personal Lookup"
{
    PageType = ListPart;
    SourceTable = Personal;
    Caption = 'Personal';
    CardPageId = "Personal Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                }
                field(Cargo; Rec.Cargo)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}