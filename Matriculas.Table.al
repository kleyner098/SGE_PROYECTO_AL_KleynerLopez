table 50104 Matricula
{
    DataClassification = ToBeClassified;
    Caption = 'Matrícula';
    LookupPageId = "Matricula List";
    DrillDownPageId = "Matricula List";

    fields
    {
        field(1; "Codigo curso"; Code[3])
        {
            Caption = 'Código curso';
            Description = 'Clave principal';
            NotBlank = true;
            TableRelation = Cursos."Codigo Curso";
        }
        field(2; "Seccion"; Text[2])
        {
            Caption = 'Sección';
            Description = 'Nº de sección - Clave ppal.';
            NotBlank = true;
            TableRelation = Clases.Seccion where("Codigo curso" = field("Codigo curso"));
        }
        field(3; "Codigo estudiante"; Code[3])
        {
            Caption = 'Código estudiante';
            Description = 'Clave principal';
            NotBlank = true;
            TableRelation = Estudiantes."Codigo estudiante";
        }
        field(4; "Fecha matric."; Date)
        {
            Description = 'Fecha de matriculación';
            NotBlank = true;
        }
        field(5; "Hora matric."; Time)
        {
            Description = 'Hora de matriculación';
            NotBlank = true;
        }

    }

    keys
    {
        key(PK; "Codigo curso", Seccion, "Codigo estudiante")
        {
            Clustered = true;
        }
        key(Second_key; "Fecha matric.", "Hora matric.")
        {
            Clustered = false;
        }
    }

}