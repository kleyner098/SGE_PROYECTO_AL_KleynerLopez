page 50125 "Estudiantes Cue Cardpart"
{
    PageType = CardPart;
    SourceTable = "Estudiantes Cue";
    Caption = 'Estadésticas de estudiantes';

    layout
    {
        area(Content)
        {
            cuegroup("Estudiantes por sexo")
            {
                Caption = 'Estudiantes por sexo';
                field("Nº de estudiantes hombres"; Rec."Nº de estudiantes hombres")
                {
                    ApplicationArea = all;
                    Caption = 'Nº de estudiantes hombres';
                    DrillDownPageId = "Estudiante List";
                }
                field("Nº de estudiantes mujeres"; Rec."Nº de estudiantes mujeres")
                {
                    ApplicationArea = all;
                    Caption = 'Nº de estudiantes mujeres';
                    DrillDownPageId = "Estudiante List";
                }
                field("Nº de matrículas"; Rec."Nº de matrículas")
                {
                    ApplicationArea = all;
                    Caption = 'Nº de matrículas';
                    DrillDownPageId = "Matricula List";
                }
            }
        }
    }

    trigger OnOpenPage();
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}