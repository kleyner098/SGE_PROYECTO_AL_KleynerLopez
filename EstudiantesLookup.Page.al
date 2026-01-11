page 50124 "Estudiantes Lookup"
{
    PageType = ListPart;
    SourceTable = Estudiantes;
    Caption = 'Estudiantes';
    CardPageId = "Estudiantes Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo estudiante"; Rec."Codigo estudiante")
                {
                    ApplicationArea = all;
                    Caption = 'Código estudiante';
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
                }
                field(Telefono; Rec.Telefono)
                {
                    Caption = 'Teléfono';
                    ApplicationArea = all;
                }
            }
        }

    }


}