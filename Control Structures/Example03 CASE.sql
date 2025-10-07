SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '
DECLARE
v_empid employee.employee_id%type;
v_jobid employee.job_id%type;
v_inc number;

BEGIN
    v_empid:='&S_EMPID';
    SELECT JOB_ID 
    INTO v_jobid
    FROM EMPLOYEE
    WHERE employee_id=v_empid;

    CASE v_jobid
        WHEN 667 THEN v_inc:=50;
        WHEN 668 THEN v_inc:=30;
        WHEN 669 THEN v_inc:=20;
        ELSE v_inc:=35;
    END CASE;
    
    UPDATE EMPLOYEE
    SET SALARY=SALARY+v_inc
    WHERE EMPLOYEE_ID=v_empid;
    COMMIT;

    DBMS_OUTPUT.PUT_LINE('The salary of the employee: '||v_empid|| ' has been increased succesfully');

EXCEPTION
WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The employee with the id: ' ||v_empid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
