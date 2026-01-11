page 50101 "Clases Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = Clases;
    Caption = 'Ficha clases';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Codigo curso"; Rec."Codigo curso")
                {
                    ApplicationArea = all;
                    Caption = 'Código curso';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field(Seccion; Rec.Seccion)
                {
                    ApplicationArea = all;
                    Caption = 'Sección';
                    Importance = Promoted;
                    ShowMandatory = true;
                    NotBlank = true;
                }
                field(Dia; Rec.Dia)
                {
                    ApplicationArea = all;
                    Caption = 'Día';
                    Importance = Promoted;
                }
                field(Hora; Rec.Hora)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
            }
            group(Localizacion)
            {
                Caption = 'Localización';
                field(Edificio; Rec.Edificio)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }
                field(Despacho; Rec.Despacho)
                {
                    ApplicationArea = all;
                    Importance = Promoted;
                }

            }
            group(Profesores)
            {
                field("Código tutor"; Rec."Código tutor")
                {
                    ApplicationArea = all;
                    Caption = 'Profesor';
                    Importance = Promoted;
                }
            }
        }
        area(FactBoxes)
        {
            part(Estaditicas; "Matriculas Asociadas FactBox")
            {
                ApplicationArea = basic, suite;
                Caption = 'Estadísticas';
                SubPageLink = "Codigo curso" = field("Codigo curso"), Seccion = field(Seccion);
            }
        }
    }

}