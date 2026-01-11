page 50105 "Cursos List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Cursos;
    Caption = 'Cursos';
    CardPageId = "Curso Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo Curso"; Rec."Codigo Curso")
                {
                    ApplicationArea = all;
                    Caption = 'Código Curso';
                }
                field("Nombre Curso"; Rec."Nombre Curso")
                {
                    ApplicationArea = all;
                }
                field("Desc. curso"; Rec."Desc. curso")
                {
                    ApplicationArea = all;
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
                }
            }
        }
    }

}