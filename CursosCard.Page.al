page 50104 "Curso Card"
{
    PageType = Card;
    SourceTable = Cursos;
    Caption = 'Ficha curso';


    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo Curso"; Rec."Codigo Curso")
                {
                    ApplicationArea = all;
                    Caption = 'Código Curso';
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Nombre Curso"; Rec."Nombre Curso")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Desc. curso"; Rec."Desc. curso")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
                field(Creditos; Rec.Creditos)
                {
                    ApplicationArea = all;
                    Caption = 'Créditos';
                }
                field(Tarifa; Rec.Tarifa)
                {
                    ApplicationArea = all;
                }
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = all;
                    Caption = 'Departamento';
                }
            }
        }

        area(FactBoxes)
        {
            part("Clase Asociada FactBox"; "Clase Asociada FactBox")
            {
                ApplicationArea = basic, suite;
                Caption = 'Clases asociadas';
                SubPageLink = "Codigo curso" = field("Codigo Curso");

            }
        }
    }

}