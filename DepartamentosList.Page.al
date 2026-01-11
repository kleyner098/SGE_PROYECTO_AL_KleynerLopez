page 50110 "Departementos List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Departamentos;
    CardPageId = "Departamentos Card";
    Caption = 'Departamentos';

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo dept."; Rec."Codigo dept.")
                {
                    ApplicationArea = all;
                    Caption = 'Código dept.';
                }
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = all;
                }
                field(Despacho; Rec.Despacho)
                {
                    ApplicationArea = all;
                }
                field("Código director"; Rec."Código director")
                {
                    Caption = 'Director';
                    ApplicationArea = all;
                }
                field("Promedio tarifa lab."; Rec."Promedio tarifa lab.")
                {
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