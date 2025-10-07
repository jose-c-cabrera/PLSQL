--Create he package specification and package body that includes the following:
-- Procedure that changes the salary of a given employee id. 
-- A function that returns the highest salary of a given department
-- A procedure that displays all the employees (last name, salary) of a given department.
--2. Test the procedures and functions of this package body

CREATE OR REPLACE PACKAGE ManageEmployees
IS

CURSOR C_EMPDEP (P_DEPID IN EMPLOYEE.DEPARTMENT_ID%TYPE)
IS SELECT LAST_NAME, SALARY
FROM EMPLOYEE
WHERE DEPARTMENT_ID = P_DEPID;

PROCEDURE UpdateSalary (P_EMPID IN EMPLOYEE.EMPLOYEE_ID%TYPE,
                        P_NEWSAL IN EMPLOYEE.SALARY%TYPE,
                        P_FLAG OUT VARCHAR2);

PROCEDURE UpdateSalary (P_LASTNAME IN EMPLOYEE.LAST_NAME%TYPE,
                        P_NEWSAL IN EMPLOYEE.SALARY%TYPE,
                        P_FLAG OUT VARCHAR2);
                        

FUNCTION HighestSalaryinDep(P_DEPID IN EMPLOYEE.DEPARTMENT_ID%TYPE) RETURN NUMBER;

PROCEDURE DisplayEmployeesInDepartment(P_DEPID IN EMPLOYEE.DEPARTMENT_ID%TYPE,
                                       P_FLAG OUT VARCHAR2);
END;


