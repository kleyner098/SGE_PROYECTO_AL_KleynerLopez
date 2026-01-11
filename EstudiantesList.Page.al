page 50107 "Estudiante List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field(Sexo; Rec.Sexo)
                {
                    ApplicationArea = all;
                }
                field("Fecha nac."; Rec."Fecha nac.")
                {
                    ApplicationArea = all;
                }
                field(Direccion; Rec.Direccion)
                {
                    ApplicationArea = all;
                    Caption = 'Dirección';
                }
                field(Telefono; Rec.Telefono)
                {
                    Caption = 'Teléfono';
                    ApplicationArea = all;
                }
                field("Codigo tutor"; Rec."Codigo tutor")
                {
                    Caption = 'Tutor';
                    ApplicationArea = all;
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}