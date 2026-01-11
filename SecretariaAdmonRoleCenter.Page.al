page 50121 "Role Center"
{
    PageType = RoleCenter;
    Caption = 'Role Center';

    layout
    {
        area(RoleCenter)
        {

            part(headline; "MainHeadLine")
            {
                ApplicationArea = basic, suite;
            }
            part("Claustro Lookup"; "Claustro Lookup")
            {
                Caption = 'Profesores';
                ApplicationArea = suite;
            }

            part("Estudiantes Lookup"; "Estudiantes Lookup")
            {
                Caption = 'Estudiantes';
                ApplicationArea = suite;
            }

            part("Personal Lookup"; "Personal Lookup")
            {
                Caption = 'Personal';
                ApplicationArea = suite;
            }

            part(control1; "Estudiantes Cue Cardpart")
            {
                ApplicationArea = Basic, Suite;
            }


        }

    }

    actions
    {

        area(Sections)
        {
            group(SecretariaSection)
            {
                Caption = 'Secretaría';
                Image = List;
                action(Matricula)
                {
                    Caption = 'Matrículas';
                    RunObject = Page "Matricula List";
                    ApplicationArea = all;
                }
                action(Estudiante)
                {
                    Caption = 'Estudiantes';
                    RunObject = Page "Estudiante List";
                    ApplicationArea = all;
                }
                action(Personal)
                {
                    RunObject = page "Personal List";
                    ApplicationArea = all;
                }
            }

            group("Jeferatura/Direccion section")
            {
                Caption = 'Jefatura/Dirección';
                Image = List;
                action(Curso)
                {
                    Caption = 'Cursos';
                    RunObject = Page "Cursos List";
                    ApplicationArea = all;
                }
                action(Clase)
                {
                    Caption = 'Clases';
                    RunObject = page "Clases List";
                    ApplicationArea = all;
                }
                action(Profesore)
                {
                    Caption = 'Profesores';
                    RunObject = page "Claustro List";
                    ApplicationArea = all;
                }
                action(Departamento)
                {
                    Caption = 'Departamentos';
                    RunObject = page "Departementos List";
                    ApplicationArea = all;
                }

            }
        }
        area(Creation)
        {
            group("Jefatura/Direccion")
            {
                Caption = 'Gestión de Jefatura/Dirección';
                action("Nuevo Cursos")
                {
                    Caption = 'Nuevo Curso';
                    RunObject = Page "Curso Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
                action("Nueva Clases")
                {
                    Caption = 'Nueva Clase';
                    RunObject = page "Clases Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
                action("Nuevo profesores")
                {
                    Caption = 'Nuevo profesor';
                    RunObject = page "Claustro Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
                action("Nuevo departamento")
                {
                    Caption = 'Nuevo departamento';
                    RunObject = page "Departamentos Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
            }

            group("Secretaria Action")
            {
                Caption = 'Gestión de Secretaría';
                action("Nueva Matrícula")
                {
                    RunObject = Page "Matricula Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
                action("Nuevo estudiante")
                {
                    RunObject = Page "Estudiantes Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
                action("Nuevo personal")
                {
                    RunObject = Page "Personal Card";
                    RunPageMode = Create;
                    Image = NewInvoice;
                    ApplicationArea = all;
                }
            }

        }

        area(Embedding)
        {
            action(Cursos)
            {
                Caption = 'Cursos';
                RunObject = Page "Cursos List";
                ApplicationArea = all;
            }
            action(Clases)
            {
                RunObject = page "Clases List";
                ApplicationArea = all;
            }
            action(Matriculas)
            {
                RunObject = page "Matricula List";
                ApplicationArea = all;
            }

            action(Estudiantes)
            {
                RunObject = page "Estudiante List";
                ApplicationArea = all;
            }

            action(Profesores)
            {
                RunObject = page "Claustro List";
                ApplicationArea = all;
            }
            action(Departamentos)
            {
                RunObject = page "Departementos List";
                ApplicationArea = all;
            }

            action(PersonalList)
            {
                Caption = 'Personal';
                RunObject = page "Personal List";
                ApplicationArea = all;
            }
        }
    }
}

profile "Jefatura/DireccionProfile"
{
    ProfileDescription = 'Secretaría/Admón. Role Center';
    RoleCenter = "Role Center";
    Caption = 'Secretaría/Admón. Role Center';
}