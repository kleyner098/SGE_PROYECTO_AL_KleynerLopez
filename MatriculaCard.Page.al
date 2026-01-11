page 50102 "Matricula Card"
{
    PageType = Card;
    SourceTable = Matricula;
    Caption = 'Ficha matrícula';


    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo curso"; Rec."Codigo curso")
                {
                    ApplicationArea = all;
                    Caption = 'Código curso';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field(Seccion; Rec.Seccion)
                {
                    ApplicationArea = all;
                    Caption = 'Sección';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field("Codigo estudiante"; Rec."Codigo estudiante")
                {
                    ApplicationArea = all;
                    Caption = 'Código estudiante';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field("Fecha matric."; Rec."Fecha matric.")
                {
                    ApplicationArea = all;
                    Caption = 'Fecha matric.';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field("Hora matric."; Rec."Hora matric.")
                {
                    ApplicationArea = all;
                    Caption = 'Hora matric.';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
            }
        }
    }


    actions
    {
        area(Navigation)
        {
            group(information)
            {
                Caption = 'Información';
                action(Curso)
                {
                    ApplicationArea = all;
                    image = Navigate;
                    RunObject = page "Curso Card";
                    RunPageLink = "Codigo Curso" = field("Codigo curso");
                }
                action(Clase)
                {
                    image = Navigate;
                    ApplicationArea = all;
                    RunObject = page "Clases Card";
                    RunPageLink = "Codigo curso" = field("Codigo curso"), Seccion = field(Seccion);
                }
            }

            group(Student)
            {
                Caption = 'Estudiante';
                action(Datos)
                {
                    ApplicationArea = all;
                    RunObject = page "Estudiantes Card";
                    image = Navigate;
                    RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
                }
                action(Matriculas)
                {
                    ApplicationArea = all;
                    Caption = 'Matrículas';
                    RunObject = page "Matricula List";
                    image = Navigate;
                    RunPageLink = "Codigo estudiante" = field("Codigo estudiante");
                }
                action(Tutor)
                {
                    ApplicationArea = all;
                    Image = Navigate;
                    RunObject = page "Claustro Card";

                    trigger OnAction()
                    var
                        EstudianteRec: Record Estudiantes;
                        TutorRec: Record Claustro;
                    begin

                        if EstudianteRec.Get(Rec."Codigo estudiante") then begin
                            if TutorRec.Get(EstudianteRec."Codigo tutor") then
                                Page.Run(Page::"Claustro Card", TutorRec)
                        end
                    end;
                }
            }

        }
    }
}