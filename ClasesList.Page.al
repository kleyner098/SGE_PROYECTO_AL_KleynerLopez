page 50100 "Clases List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = Clases;
    Caption = 'Clases';
    CardPageId = "Clases Card";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Codigo curso"; Rec."Codigo curso") { ApplicationArea = all; }
                field(Seccion; Rec.Seccion)
                {
                    ApplicationArea = all;
                    Caption = 'Sessión';
                }
                field(Dia; Rec.Dia) { ApplicationArea = all; }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = all;
                }
                field(Edificio; Rec.Edificio) { ApplicationArea = all; }
                field(Despacho; Rec.Despacho) { ApplicationArea = all; }
                field("Código tutor"; Rec."Código tutor") { ApplicationArea = all; }
            }
        }

    }
}