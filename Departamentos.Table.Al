table 50101 Departamentos
{
    DataClassification = ToBeClassified;
    LookupPageId = "Departamentos Lookup";

    fields
    {
        field(1; "Codigo dept."; Code[4])
        {
            Caption = 'Código dept.';
            Description = 'Clave Principal';
            NotBlank = true;
        }
        field(2; Edificio; Text[2])
        {
            Description = 'Ubicación';
        }
        field(3; Despacho; Integer)
        {
            MinValue = 0;
        }
        field(4; "Código director"; Code[2])
        {
            TableRelation = Claustro;
        }
        field(5; "Promedio tarifa lab."; Decimal)
        {
            DecimalPlaces = 2;
            FieldClass = FlowField;
            CalcFormula = sum(Cursos.Tarifa where("Codigo dept." = field("Codigo dept.")));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Codigo dept.")
        {
            Clustered = true;
        }
        key(Second_Key; Despacho)
        {
            Clustered = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Codigo dept.", Edificio, Despacho) { }
    }
}