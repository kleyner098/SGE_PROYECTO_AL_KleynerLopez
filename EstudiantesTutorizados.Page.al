page 50122 "Estudiante Tutorizados SubForm"
{
    Caption = 'Alumnos Tutoría';
    PageType = ListPart;
    Editable = false;
    SourceTable = Estudiantes;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo estudiante"; Rec."Codigo estudiante")
                {
                    ApplicationArea = all;
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Estudiante)
            {
                action(Matrícula)
                {
                    ApplicationArea = all;
                    RunObject = page "Matricula List";
                    RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
                }
                action(Datos)
                {
                    ApplicationArea = all;
                    RunObject = page "Estudiantes Card";
                    RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
                }
            }
        }
    }
}