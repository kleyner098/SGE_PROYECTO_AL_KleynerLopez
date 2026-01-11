page 50111 "Claustro List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Claustro;
    Caption = 'Profesores';
    CardPageId = "Claustro Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo profesor"; Rec."Codigo profesor")
                {
                    ApplicationArea = all;
                    Caption = 'Código Profesor';
                }
                field(Nombre; Rec.Nombre)
                {
                    ApplicationArea = all;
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