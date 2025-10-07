SET SERVEROUTPUT ON
SET VERIFY OFF
DECLARE
    CURSOR C_EMP 
    IS SELECT LAST_NAME, SALARY, DEPARTMENT_ID, NAME
    FROM EMPLOYEE
    JOIN DEPARTMENT USING (DEPARTMENT_ID); 


v_lastname employee.last_name%type;
v_salary employee.salary%type;
v_depid employee.department_id%type;
v_depname department.name%type;

BEGIN
    Open C_EMP;
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME     SALARY     DEPARTMENT ID    NAME');
    DBMS_OUTPUT.PUT_LINE('==============================================');

    FETCH C_EMP INTO v_lastname, v_salary, v_depid, v_depname;
    WHILE       C_EMP%FOUND            LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(v_lastname,15,' ')||
                            RPAD(v_salary,10,' ') ||
                            RPAD(v_depid,15,' ') ||
                            v_depname);
    
    FETCH C_EMP INTO v_lastname, v_salary, v_depid, v_depname;
    END LOOP;
    close C_EMP;

END;