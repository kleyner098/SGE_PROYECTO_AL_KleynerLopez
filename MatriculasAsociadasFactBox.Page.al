page 50116 "Matriculas Asociadas FactBox"
{
    PageType = CardPart;
    SourceTable = Clases;

    layout
    {
        area(Content)
        {
            group(numMatricula)
            {
                Caption = 'Matriculas Asociadas';
                field(NumMatriculas; Rec.NumMatriculas)
                {
                    ApplicationArea = all;
                    Caption = 'Número de matrículas';
                }
            }
        }
    }
}