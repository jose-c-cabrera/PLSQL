SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '

DECLARE
v_empid employee.employee_id%type;
v_inc number;
v_salary employee.salary%type;

BEGIN
    v_empid:='&S_EMPID';
    SELECT SALARY 
    INTO V_SALARY 
    FROM EMPLOYEE
    WHERE EMPLOYEE_ID =v_empid;

    IF v_salary > 2000 THEN 
    v_inc:=50;
    ELSIF v_salary >1000 THEN 
    v_inc:=30;
    ELSE
    v_inc:=20;
    END IF;

    UPDATE EMPLOYEE
    SET SALARY = SALARY+v_inc
    WHERE EMPLOYEE_ID = v_empid;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('===============================');
    DBMS_OUTPUT.PUT_LINE('The salary of the employee with the id: ' || v_empid || 
                        ' has been increased and becomes: ' || (v_salary+v_inc));


EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The employee with the id: ' ||v_empid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;