table 50107 "Estudiantes Cue"
{
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Nº de estudiantes hombres"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Estudiantes
                where(Sexo = const(H)));
        }
        field(3; "Nº de estudiantes mujeres"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Estudiantes
                where(Sexo = const(M)));
        }

        field(4; "Nº de matrículas"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Matricula);
        }
    }


    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}