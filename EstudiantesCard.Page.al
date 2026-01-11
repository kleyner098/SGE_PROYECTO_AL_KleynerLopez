page 50106 "Estudiantes Card"
{
    PageType = Card;
    SourceTable = Estudiantes;
    Caption = 'Ficha estudiante';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo estudiante"; Rec."Codigo estudiante")
                {
                    ApplicationArea = all;
                    Caption = 'Código estudiante';
                    NotBlank = true;
                    Importance = Promoted;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                    NotBlank = true;
                    Importance = Promoted;
                }
                field(Sexo; Rec.Sexo)
                {
                    ApplicationArea = all;
                }
                field("Fecha nac."; Rec."Fecha nac.")
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
            }
            group(Comunicacion)
            {
                Caption = 'Comunicación';
                field(Direccion; Rec.Direccion)
                {
                    ApplicationArea = all;
                    Caption = 'Dirección';
                    Importance = Promoted;
                }
                field(Telefono; Rec.Telefono)
                {
                    Caption = 'Teléfono';
                    ApplicationArea = all;
                    Importance = Promoted;
                }
            }
            group(Tutoria)
            {
                Caption = 'Tutoría';
                field("Codigo tutor"; Rec."Codigo tutor")
                {
                    Caption = 'Tutor';
                    ApplicationArea = all;
                    Importance = Promoted;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Nueva matrícula")
            {
                ApplicationArea = all;
                Promoted = true;
                Image = Action;
                RunObject = page "Matricula Card";
                RunPageMode = Create;
                RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
            }
        }
        area(Navigation)
        {
            action(Matrículas)
            {
                ApplicationArea = all;
                Image = Navigate;
                RunObject = page "Matricula List";
                RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
            }
        }
    }
}