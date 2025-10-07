SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_DEPID PROMPT 'ENTER THE DEPARTMENT ID: '
ACCEPT S_JOBID PROMPT 'ENTER THE JOB ID: '

DECLARE
        v_depid employee.department_id%type;
        v_jobid employee.job_id%type;

    TYPE T_EmpRec is RECORD(
        v_depid employee.department_id%type,
        v_jobid employee.job_id%type,
        v_first_name employee.first_name%type,
        v_function job.function%type,
        v_last_name employee.last_name%type,
        v_salary employee.salary%type);

    TYPE T_EmpList is TABLE OF T_EmpRec;
    V_EmpList T_EmpList;
    v_sum_salary number:=0;
    --v_avg_salary number:=0;

BEGIN
    v_depid := '&S_DEPID';
    v_jobid :='&S_JOBID';
    SELECT DEPARTMENT_ID, JOB_ID, FIRST_NAME, FUNCTION, LAST_NAME, SALARY BULK COLLECT INTO V_EmpList
    FROM EMPLOYEE 
    JOIN job  USING(job_id)
    WHERE DEPARTMENT_ID = v_depid AND JOB_ID =v_jobid;

    DBMS_OUTPUT.PUT_LINE('==================================');
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT ID     JOBID    FIRST NAME   FUNCTION   LAST NAME   SALARY');
    DBMS_OUTPUT.PUT_LINE('==================================');
    
    FOR i IN V_EmpList.FIRST..V_EmpList.LAST LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(V_EmpList(i).v_depid,15,' ')||
                        RPAD(V_EmpList(i).v_jobid,15,' ')||
                        RPAD(V_EmpList(i).v_first_name,15,' ')||
                        RPAD(V_EmpList(i).v_function,15,' ')||
                        RPAD(V_EmpList(i).v_last_name,15,' ')||
                        (V_EmpList(i).v_salary));
    v_sum_salary:=v_sum_salary+V_EmpList(i).v_salary;

    
    END LOOP;
   DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('The sum of salary is: '|| v_sum_salary);
    DBMS_OUTPUT.PUT_LINE('The avg of salary is: '|| v_sum_salary/V_EmpList.Last);
    DBMS_OUTPUT.PUT_LINE('==========================================');
   
   END;


