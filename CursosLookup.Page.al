page 50112 "Cursos Lookup"
{
    Caption = 'Cursos';
    CardPageId = "Curso Card";
    PageType = List;
    SourceTable = Cursos;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    Caption = 'Código';
                    ApplicationArea = all;
                }
                field("Nombre Curso"; Rec."Nombre Curso")
                {
                    Caption = 'Nombre';
                    ApplicationArea = all;
                }
                field("Desc. curso"; Rec."Desc. curso")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}