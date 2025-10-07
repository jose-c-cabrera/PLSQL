SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_DEPTID PROMPT 'ENTER DEPARTMENT ID: '
DECLARE 
TYPE t_depsalary IS RECORD(
    v_dept_name department.name%type,
    v_max_salary employee.salary%type,
    v_min_salary employee.salary%type
    );
    r_depsalary t_depsalary;
    v_deptid employee.department_id%type;
BEGIN
    v_deptid:= '&S_DEPTID';
    
    SELECT NAME, MAX(SALARY), MIN(SALARY)
    INTO r_depsalary
    FROM EMPLOYEE
    JOIN DEPARTMENT
    USING(DEPARTMENT_ID)
    WHERE DEPARTMENT_ID = v_deptid
    GROUP BY NAME;
    DBMS_OUTPUT.PUT_LINE('===========================');
    DBMS_OUTPUT.PUT_LINE('DEPATMENT NAME: '||r_depsalary.v_dept_name);
    DBMS_OUTPUT.PUT_LINE('MAX SALARY: ' || r_depsalary.v_max_salary);
    DBMS_OUTPUT.PUT_LINE('MIN SALARY: ' || r_depsalary.v_min_salary);
    DBMS_OUTPUT.PUT_LINE('===========================');


EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The department with the id: '|| v_deptid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
