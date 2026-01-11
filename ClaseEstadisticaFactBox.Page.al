page 50115 "Clase Asociada FactBox"
{
    PageType = CardPart;
    SourceTable = Clases;
    Caption = 'Clases asociadas';

    layout
    {
        area(Content)
        {
            repeater(Clases)
            {
                field(Dia; Rec.Dia)
                {
                    ApplicationArea = all;
                    Caption = 'Día';
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = all;
                }
                field("Código tutor"; Rec."Código tutor")
                {
                    ApplicationArea = all;
                    Caption = 'Profesor';
                }
            }
        }
    }
}