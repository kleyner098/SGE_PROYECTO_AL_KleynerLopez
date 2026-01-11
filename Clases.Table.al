table 50102 Clases
{
    DataClassification = ToBeClassified;
    LookupPageId = "Clase Lookup";
    DrillDownPageId = "Clases List";

    fields
    {
        field(1; "Codigo curso"; Code[3])
        {
            Caption = 'Código curso';
            Description = 'Clave principal';
            NotBlank = true;
            TableRelation = Cursos;
        }
        field(2; "Seccion"; Text[2])
        {
            Caption = 'Nº de sección-Clave ppal.';
            NotBlank = true;
        }
        field(3; Dia; Enum Dias)
        {
            Caption = 'Día';
            Description = 'Día de la semana';
        }
        field(4; Hora; Time)
        {
            Description = 'Hora de la clase';
        }
        field(5; Edificio; Text[2]) { }
        field(6; Despacho; Integer)
        {
            MinValue = 0;
        }
        field(7; "Código tutor"; Code[2])
        {
            TableRelation = Claustro;
        }
        field(8; NumMatriculas; Integer)
        {
            Caption = 'Número de matrículas';
            FieldClass = FlowField;
            CalcFormula = count(Matricula where("Codigo curso" = field("Codigo curso"), "Seccion" = field("Seccion")));
        }
    }

    keys
    {
        key(PK; "Codigo curso", Seccion)
        {
            Clustered = true;
        }
        key(Second_Key; Dia)
        {
            Clustered = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Codigo curso", Seccion, Dia, Hora) { }
    }

}