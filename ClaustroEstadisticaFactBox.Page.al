page 50119 "Claustro Estadisticas FactBox"
{
    PageType = CardPart;
    SourceTable = Claustro;

    layout
    {
        area(Content)
        {
            group(Estadísticas)
            {
                field("Num. ayud."; Rec."Num. ayud.")
                {
                    ApplicationArea = all;

                }
                field(NumClase; Rec."Num Clase")
                {
                    Caption = 'Número de clases';
                    ApplicationArea = all;
                }
            }
        }
    }
}