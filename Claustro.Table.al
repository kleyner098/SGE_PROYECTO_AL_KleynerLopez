table 50105 Claustro
{
    DataClassification = ToBeClassified;
    LookupPageId = "Claustro Lookup";

    fields
    {
        field(1; "Codigo profesor"; Code[2])
        {
            Caption = 'Código profesor';
            Description = 'Clave principal';
            NotBlank = true;
        }
        field(2; Nombre; Text[30])
        {
            NotBlank = true;
        }
        field(3; "Direccion"; Text[50])
        {
            Caption = 'Dirección';
        }
        field(4; "Fecha contr."; Date)
        {
            Description = 'Fecha de contratación';
        }

        field(6; Sueldo; Decimal)
        {
            MinValue = 0;
            DecimalPlaces = 2;
        }
        field(7; "Código dept."; Code[4])
        {
            TableRelation = Departamentos;
        }
        field(8; "Num Clase"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Clases where("Código tutor" = field("Codigo profesor"),
            Dia = field("Días de la semana")));
        }
        field(9; "Num. ayud."; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Personal where("Codigo profesor" = field("Codigo profesor")));
        }

        field(10; "Días de la semana"; Enum Dias)
        {
            FieldClass = FlowFilter; // filtro para saber que dias de la semana tienen clases
        }

    }

    keys
    {
        key(PK; "Codigo profesor")
        {
            Clustered = true;
        }
        key(Second_key; Nombre, Direccion) { }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Codigo profesor", Nombre) { }
    }
}