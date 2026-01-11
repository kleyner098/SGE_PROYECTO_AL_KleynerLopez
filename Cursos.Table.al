table 50100 Cursos
{
    DataClassification = ToBeClassified;
    LookupPageId = "Cursos Lookup";
    DrillDownPageId = "Cursos List";

    fields
    {
        field(1; "Codigo Curso"; Code[3])
        {
            Caption = 'Código Curso';
            DataClassification = ToBeClassified;
            Description = 'Clave principal';
            NotBlank = true;          //Obligatorio

        }
        field(2; "Nombre Curso"; Text[30])
        {
            NotBlank = true;      //Obligatorio
        }
        field(3; "Desc. curso"; Text[30])
        {
            Description = 'Descripción del curso';
        }
        field(4; "Creditos"; Integer)
        {
            Caption = 'Créditos';
            InitValue = 0;   //Valor por defecto
        }
        field(5; Tarifa; Decimal)
        {
            Description = 'Tarifa laboratorio';
            DecimalPlaces = 2;  // Dos decimales
            MinValue = 0;       //Valor minimo
        }
        field(6; "Codigo dept."; Code[4])
        {
            TableRelation = Departamentos;
        }

    }

    keys
    {
        key(Pk; "Codigo Curso")
        {
            Clustered = true;
        }
        key(Second_key; "Nombre Curso")
        {
            Clustered = false;
            Unique = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Codigo Curso", "Nombre Curso") { }
    }

}