table 50106 Personal
{
    DataClassification = ToBeClassified;
    DrillDownPageId = "Personal List";
    LookupPageId = "Personal Lookup";

    fields
    {
        field(1; "Codigo personal"; Code[3])
        {
            Caption = 'Código personal';
            Description = 'Clave principal';
            NotBlank = true;
        }
        field(2; Nombre; Text[30])
        {
            NotBlank = true;
        }
        field(3; Cargo; Text[20]) { }
        field(4; Sueldo; Decimal)
        {
            MinValue = 0;
            DecimalPlaces = 2;
        }
        field(5; "Codigo profesor"; Code[2])
        {
            Caption = 'Profesor a cargo';
            TableRelation = Claustro."Codigo profesor";
        }

    }

    keys
    {
        key(PK; "Codigo personal")
        {
            Clustered = true;
        }
        key(Second_key; Cargo) { }
    }



}