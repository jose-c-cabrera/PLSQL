SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '
DECLARE
v_empid employee.employee_id%type;
v_salary employee.salary%type;

BEGIN
    v_empid:='&S_EMPID';
    SELECT SALARY INTO V_SALARY
    FROM EMPLOYEE
    WHERE EMPLOYEE_ID = v_empid;
    IF v_salary > 2000 THEN
    DBMS_OUTPUT.PUT_LINE('The salary of the employee: ' ||v_empid|| ' is greater than 2000');
    ELSE 
    DBMS_OUTPUT.PUT_LINE('The salary of the employee: ' ||v_empid|| ' is less than or equal to 2000');
    END IF;

    
EXCEPTION
WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The location with the id: '|| v_empid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('ERROR');
END;