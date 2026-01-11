page 50126 "Departamentos Lookup"
{
    PageType = ListPart;
    Caption = 'Departamentos';
    CardPageId = "Departamentos Card";
    SourceTable = Departamentos;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = all;
                    Caption = 'Código dep.';
                }
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = all;
                }
                field(Despacho; Rec.Despacho)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
