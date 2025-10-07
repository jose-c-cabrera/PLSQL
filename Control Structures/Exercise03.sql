SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '
DECLARE
v_empid employee.employee_id%type;
v_lastname employee.LAST_NAME%type;
v_hiredate employee.hire_date%type;
v_salary employee.salary%type;
v_avg_salary number;
v_inc number;
v_newsalary number;
BEGIN
    v_empid:='&S_EMPID';

    SELECT EMPLOYEE_ID, SALARY, LAST_NAME, HIRE_DATE
    INTO v_empid, v_salary, v_lastname, v_hiredate
    FROM EMPLOYEE
    WHERE EMPLOYEE_ID=v_empid;
    --GROUP BY EMPLOYEE_ID, SALARY, LAST_NAME, HIRE_DATE;
    SELECT AVG(SALARY)
    INTO v_avg_salary
    FROM EMPLOYEE;
    CASE
        WHEN v_salary < v_avg_salary THEN v_inc:=100;
        WHEN v_salary >= v_avg_salary AND v_salary < (1/2*(v_avg_salary)) THEN v_inc:=120;
        WHEN v_salary >= (3/2*(v_avg_salary)) AND v_salary < (7/4*(v_avg_salary)) THEN v_inc:=150;
        ELSE v_inc:=200;

    END CASE;

    v_newsalary := v_salary+v_inc;

    UPDATE EMPLOYEE 
    SET SALARY = v_salary+v_inc
    WHERE EMPLOYEE_ID=v_empid;
   

    DBMS_OUTPUT.PUT_LINE('=========================');
    DBMS_OUTPUT.PUT_LINE('Last name: ' || v_lastname);
    DBMS_OUTPUT.PUT_LINE('Hire Date: ' || v_hiredate);
    DBMS_OUTPUT.PUT_LINE('Old Salary: '|| v_salary);
    DBMS_OUTPUT.PUT_LINE('New Salary: ' || v_newsalary);
    DBMS_OUTPUT.PUT_LINE('=========================');

EXCEPTION
WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The employee with the id: ' ||v_empid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;

