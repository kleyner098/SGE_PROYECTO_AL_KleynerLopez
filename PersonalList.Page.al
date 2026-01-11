page 50118 "Personal List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Personal;
    CardPageId = "Personal Card";
    Caption = 'Personal';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo personal"; Rec."Codigo personal")
                {
                    ApplicationArea = all;
                    Caption = 'Código personal';
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                }
                field(Cargo; Rec.Cargo)
                {
                    ApplicationArea = all;
                }
                field(Sueldo; Rec.Sueldo)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

}