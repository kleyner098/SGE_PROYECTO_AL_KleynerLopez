page 50109 "Departamentos Card"
{
    PageType = Card;
    SourceTable = Departamentos;
    Caption = 'Ficha departementos';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = all;
                    Caption = 'Código dept.';
                    ShowMandatory = true;
                    NotBlank = true;
                    Importance = Promoted;
                }
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
                field(Despacho; Rec.Despacho)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
                field("Código director"; Rec."Código director")
                {
                    Caption = 'Director';
                    ApplicationArea = all;
                }
                field("Promedio tarifa lab."; Rec."Promedio tarifa lab.")
                {
                    ApplicationArea = all;
                }

            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Profesores)
            {
                ApplicationArea = all;
                Image = Navigate;
                RunObject = page "Claustro Lookup";
                RunPageLink = "Código dept." = field("Codigo dept.");
            }
            action(Director)
            {
                ApplicationArea = all;
                Image = Navigate;
                RunObject = page "Claustro Lookup";
                RunPageLink = "Codigo profesor" = field("Código director");
            }
        }
    }

    var
        myInt: Integer;
}