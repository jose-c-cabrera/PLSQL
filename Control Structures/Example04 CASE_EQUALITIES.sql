SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '
DECLARE
v_empid employee.employee_id%type;
v_inc number;
v_lastname employee.LAST_NAME%type;
v_salary employee.salary%type;

BEGIN
    v_empid:='&S_EMPID';

    SELECT SALARY, LAST_NAME
    INTO v_salary, v_lastname
    FROM EMPLOYEE
    WHERE EMPLOYEE_ID=v_empid;
    CASE
        WHEN v_salary < 1000 THEN v_inc:=35;
        WHEN v_salary < 2000 THEN v_inc:=40;
        ELSE v_inc:=50;

    END CASE;

    UPDATE EMPLOYEE 
    SET SALARY = v_salary+v_inc
    WHERE EMPLOYEE_ID=v_empid;
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('=========================');
    DBMS_OUTPUT.PUT_LINE('Last name: ' || v_lastname);
    DBMS_OUTPUT.PUT_LINE('Old Salary: '|| v_salary);
    DBMS_OUTPUT.PUT_LINE('New Salary: ' || (v_salary+v_inc));
    DBMS_OUTPUT.PUT_LINE('=========================');

EXCEPTION
WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The employee with the id: ' ||v_empid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;