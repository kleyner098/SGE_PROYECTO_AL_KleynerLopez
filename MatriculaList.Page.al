page 50103 "Matricula List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Matricula;
    Caption = 'Matrículas';
    CardPageId = "Matricula Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo curso"; Rec."Codigo curso")
                {
                    ApplicationArea = all;
                    Caption = 'Código curso';
                }
                field(Seccion; Rec.Seccion)
                {
                    ApplicationArea = all;
                    Caption = 'Sección';
                }
                field("Codigo estudiante"; Rec."Codigo estudiante")
                {
                    ApplicationArea = all;
                    Caption = 'Código estudiante';
                }
                field("Fecha matric."; Rec."Fecha matric.")
                {
                    ApplicationArea = all;
                    Caption = 'Fecha matric.';
                }
                field("Hora matric."; Rec."Hora matric.")
                {
                    ApplicationArea = all;
                    Caption = 'Fecha matric.';
                }
            }
        }
    }

}