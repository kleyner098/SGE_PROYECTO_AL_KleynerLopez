page 50123 MainHeadLine
{
    PageType = HeadlinePart;
    layout
    {
        area(Content)
        {

            field(HeadLine1; hdl1Txt)
            {
                ApplicationArea = All;
            }
            field(HeadLine2; hdl2Txt)
            {
                ApplicationArea = All;
                trigger OnDrillDown()
                var
                    DrillDownURLTxt: Label 'https://gregoriofer.com', Locked = True;
                begin
                    Hyperlink(DrillDownURLTxt)
                end;
            }
        }
    }

    var
        hdl1Txt: Label 'Bienvenido de nuevo';
        hdl2Txt: Label 'Centro de Enseñanza GREGORIO FERNÁNDEZ';
}
