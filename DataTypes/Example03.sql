SET SERVEROUTPUT ON
PROMPT ============================
ACCEPT S_EMPID PROMPT 'ENTER THE EMPLOYEE ID: '
DECLARE
v_lastname employee.LAST_NAME%type;
v_salary   employee.salary%type;
v_deptid   employee.DEPARTMENT_ID%type;
v_deptname department.name%type;
v_empid employee.employee_id%type;
BEGIN
    v_empid:='&S_EMPID';
    SELECT LAST_NAME,SALARY,DEPARTMENT_ID,NAME
    INTO v_lastname, v_salary, v_deptid, v_deptname
    FROM EMPLOYEE
    JOIN DEPARTMENT
    USING (DEPARTMENT_ID)
    WHERE EMPLOYEE_ID = v_empid;

    DBMS_OUTPUT.PUT_LINE('==================================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME: '||v_lastname);
    DBMS_OUTPUT.PUT_LINE('SALARY: '|| v_salary);
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT ID: '|| v_deptid);
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT NAME: '|| v_deptname);
    DBMS_OUTPUT.PUT_LINE('==================================');

EXCEPTION
        WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('THE EMPLOYEE WITH ID '|| v_empid || ' DOESNT EXIST');
        WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR');
END;