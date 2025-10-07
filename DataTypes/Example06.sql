SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '
DECLARE
TYPE t_emp_table IS TABLE OF VARCHAR(20) INDEX BY BINARY_INTEGER;
v_emp_table t_emp_table;
v_empid employee.employee_id%type;
BEGIN
    v_empid:='&S_EMPID';
        SELECT LAST_NAME, HIRE_DATE, SALARY,JOB_ID
        INTO v_emp_table(0), v_emp_table(1), v_emp_table(2), v_emp_table(3)
        FROM EMPLOYEE
        WHERE EMPLOYEE_ID = v_empid;
        
    DBMS_OUTPUT.PUT_LINE('===========================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME: '||v_emp_table(0));
    DBMS_OUTPUT.PUT_LINE('HIRE DATE: '||v_emp_table(1));
    DBMS_OUTPUT.PUT_LINE('SALARY: '||v_emp_table(2));
    DBMS_OUTPUT.PUT_LINE('JOB ID: '||v_emp_table(3));
    DBMS_OUTPUT.PUT_LINE('===========================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The EMPLOYEE with the id: '|| v_empid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('ERROR');
END;