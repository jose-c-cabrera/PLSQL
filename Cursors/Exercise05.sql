SET SERVEROUTPUT ON
SET VERIFY OFF
ACCEPT S_DEPID PROMPT 'ENTER THE DEP ID: '
ACCEPT S_JOBID PROMPT 'ENTER THE JOB ID: '

DECLARE
V_EMPLOYEE_ID EMPLOYEE.EMPLOYEE_ID%TYPE;
V_LAST_NAME EMPLOYEE.LAST_NAME%TYPE;
V_SALARY EMPLOYEE.SALARY%TYPE;
V_DEPT_NAME DEPARTMENT.NAME%TYPE;
V_JOB_TITLE JOB.FUNCTION%TYPE;
V_JOB_ID JOB.JOB_ID%TYPE;
V_DEP_ID DEPARTMENT.DEPARTMENT_ID%TYPE;

    CURSOR C_EMP (p_depid IN DEPARTMENT.DEPARTMENT_ID%type, p_jobid IN job.job_id%type) 
    IS 
        SELECT EMPLOYEE_ID, LAST_NAME, SALARY, NAME, FUNCTION
        FROM EMPLOYEE 
        JOIN DEPARTMENT USING(DEPARTMENT_ID)
        JOIN JOB USING(JOB_ID)
        WHERE DEPARTMENT_ID = p_depid AND JOB_ID = p_jobid ;
BEGIN
V_DEP_ID:= '&S_DEPID';
V_JOB_ID:= '&S_JOBID';


    DBMS_OUTPUT.PUT_LINE('=============================================================================');
    DBMS_OUTPUT.PUT_LINE('EMPLOYEE ID      LAST NAME        SALARY        DEPARTMENT NAME      JOB TITLE');
    DBMS_OUTPUT.PUT_LINE('=============================================================================');

           
    FOR empjob_rec IN C_EMP(V_DEP_ID, V_JOB_ID) LOOP
            DBMS_OUTPUT.PUT_LINE(RPAD(empjob_rec.EMPLOYEE_ID,6,' ')
                                ||RPAD(empjob_rec.LAST_NAME, 20, ' ')
                                ||RPAD(empjob_rec.SALARY, 30, ' ')
                                ||RPAD(empjob_rec.NAME, 30, ' ')
                                ||empjob_rec.FUNCTION);
            
    END LOOP;
EXCEPTION WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('THE STATE ' || V_JOB_ID ||'A' || V_DEP_ID || ' DOESNT EXIST');
END;