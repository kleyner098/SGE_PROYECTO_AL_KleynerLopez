page 50113 "Clase Lookup"
{
    Caption = 'Clases';
    CardPageId = "Clases Card";
    PageType = List;
    SourceTable = Clases;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo curso"; Rec."Codigo curso")
                {
                    Caption = 'Código curso';
                    ApplicationArea = all;
                }
                field(Seccion; Rec.Seccion)
                {
                    Caption = 'Sección';
                    ApplicationArea = all;
                }
                field(Dia; Rec.Dia)
                {
                    Caption = 'Día';
                    ApplicationArea = all;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

}