table 50103 Estudiantes
{
    DataClassification = ToBeClassified;
    LookupPageId = "Estudiante List";

    fields
    {
        field(1; "Codigo estudiante"; Code[3])
        {
            Caption = 'Codigo estudiante';
            Description = 'Clave principal';
            NotBlank = true;
        }
        field(2; Nombre; Text[30])
        {
            NotBlank = true;
        }
        field(3; Sexo; Enum Sexo) { }
        field(4; Direccion; Text[50]) { }
        field(5; Telefono; Text[9])
        {
            Caption = 'Teléfono';
        }
        field(6; "Fecha nac."; Date)
        {
            Description = 'Fecha nacimiento';
        }
        field(7; "Codigo tutor"; Code[2])
        {
            Caption = 'Código tutor';
            TableRelation = Claustro."Codigo profesor";
        }
    }

    keys
    {
        key(PK; "Codigo estudiante")
        {
            Clustered = true;
        }
        key(Second_Key; Nombre, Direccion)
        {
            Clustered = false;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Codigo estudiante", Nombre, Sexo) { }
    }

}