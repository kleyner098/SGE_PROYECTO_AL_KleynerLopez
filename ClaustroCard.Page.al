page 50108 "Claustro Card"
{
    PageType = Card;
    SourceTable = Claustro;
    Caption = 'Ficha profesor';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo profesor"; Rec."Codigo profesor")
                {
                    ApplicationArea = all;
                    Caption = 'Código Profesor';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field(Direccion; Rec.Direccion)
                {
                    ApplicationArea = all;
                    Caption = 'Dirección';
                }
                field("Código dept."; Rec."Código dept.")
                {
                    ApplicationArea = all;
                    Caption = 'Depertamento';
                }
            }
            group(Alumnos)
            {

            }
            group(Laboral)
            {
                field("Fecha contr."; Rec."Fecha contr.")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
                field(Sueldo; Rec.Sueldo)
                {
                    ApplicationArea = all;
                }
            }

            part("Alumnos Tutoría"; "Estudiante Tutorizados SubForm")
            {
                ApplicationArea = all;
                SubPageLink = "Codigo tutor" = field("Codigo profesor");
            }
        }
        area(FactBoxes)
        {
            part(Estaditicas; "Claustro Estadisticas FactBox")
            {
                ApplicationArea = basic, suite;
                Caption = 'Estadísticas';
                SubPageLink = "Codigo profesor" = field("Codigo profesor");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Nuevo alumno")
            {
                ApplicationArea = all;
                RunObject = page "Estudiantes Card";
                Promoted = true;
                RunPageMode = Create;
                Image = Action;
                RunPageLink = "Codigo tutor" = field("Codigo profesor");
            }
        }
    }
}