page 50117 "Personal Card"
{
    PageType = Card;
    SourceTable = Personal;
    Caption = 'Ficha Personal';

    layout
    {
        area(Content)
        {
            group(General)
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
                field("Codigo profesor"; Rec."Codigo profesor")
                {
                    Caption = 'Profesor a cargo';
                    TableRelation = Claustro."Codigo profesor";
                    ApplicationArea = all;
                }
            }
        }
    }

}