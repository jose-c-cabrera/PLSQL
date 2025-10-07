SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_JOBID PROMPT 'ENTER JOB ID: '
ACCEPT S_DEPID PROMPT 'ENTER DEPT ID:'
DECLARE 
TYPE t_jobdepsalary IS RECORD(
    v_job_title job.FUNCTION%type,
    v_dept_name department.name%type,
    v_sum_salary employee.salary%type,
    v_avg_salary employee.salary%type
    );

    r_jobdepsalary t_jobdepsalary;
    v_deptid employee.department_id%type;
    v_jobid employee.job_id%type;
BEGIN
    v_jobid:= &S_JOBID;
    v_deptid:= &S_DEPID;

    SELECT FUNCTION, NAME, SUM(SALARY), AVG(SALARY)
    INTO r_jobdepsalary
    FROM EMPLOYEE
    JOIN DEPARTMENT ON DEPARTMENT.DEPARTMENT_ID = EMPLOYEE.DEPARTMENT_ID
    JOIN JOB ON JOB.JOB_ID = EMPLOYEE.JOB_ID
    WHERE EMPLOYEE.DEPARTMENT_ID = v_deptid AND EMPLOYEE.JOB_ID=v_jobid
    GROUP BY FUNCTION, NAME;

    DBMS_OUTPUT.PUT_LINE('===========================');
    DBMS_OUTPUT.PUT_LINE('JOB TITLE: '||r_jobdepsalary.v_job_title);
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT NAME: ' || r_jobdepsalary.v_dept_name);
    DBMS_OUTPUT.PUT_LINE('SUM SALARY: ' || r_jobdepsalary.v_sum_salary);
    DBMS_OUTPUT.PUT_LINE('AVG SALARY: ' || r_jobdepsalary.v_avg_salary);
    DBMS_OUTPUT.PUT_LINE('===========================');


EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The department with the id: '|| v_deptid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;