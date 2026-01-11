page 50114 "Claustro Lookup"
{
    Caption = 'Profesores';
    CardPageId = "Claustro Card";
    PageType = ListPart;
    SourceTable = Claustro;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo profesor"; Rec."Codigo profesor")
                {
                    Caption = 'Código profesor';
                    ApplicationArea = all;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                }
                field("Código dept."; Rec."Código dept.")
                {
                    ApplicationArea = all;
                }
            }
        }

    }

}