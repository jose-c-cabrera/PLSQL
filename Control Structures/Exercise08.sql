SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_EMPID PROMPT 'ENTER EMPLOYEE ID: '

DECLARE 
        v_empid EMPLOYEES.EMPLOYEE_ID%TYPE;

    TYPE T_EmployeeTitle IS RECORD(
        v_empid EMPLOYEES.EMPLOYEE_ID%TYPE,
        v_last_name EMPLOYEES.LAST_NAME%TYPE,
        v_jobid EMPLOYEES.JOB_ID%TYPE,
        v_title JOBS.JOB_TITLE%TYPE,
        v_start_date JOB_HISTORY.START_DATE%TYPE,
        v_end_date JOB_HISTORY.END_DATE%TYPE);

    TYPE T_EmpList is TABLE OF T_EmployeeTitle;
    V_EmpList T_EmpList;


BEGIN
v_empid:= '&S_EMPID';

    SELECT EMPLOYEES.EMPLOYEE_ID, LAST_NAME, EMPLOYEES.JOB_ID, JOB_TITLE, START_DATE, END_DATE BULK COLLECT INTO V_EmpList
    FROM EMPLOYEES
    JOIN JOBS ON JOBS.JOB_ID = EMPLOYEES.JOB_ID
    JOIN JOB_HISTORY ON JOB_HISTORY.EMPLOYEE_ID = EMPLOYEES.EMPLOYEE_ID
    WHERE EMPLOYEES.EMPLOYEE_ID = v_empid;

DBMS_OUTPUT.PUT_LINE('==================================');
    DBMS_OUTPUT.PUT_LINE('EMPLOYEE ID     LAST NAME    JOB ID   JOB TITLE   START DATE    END DATE');
    DBMS_OUTPUT.PUT_LINE('==================================');

FOR i IN V_EmpList.FIRST..V_EmpList.LAST LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(V_EmpList(i).v_empid,15,' ')||
                        RPAD(V_EmpList(i).v_last_name,15,' ')||
                        RPAD(V_EmpList(i).v_jobid,15,' ')||
                        RPAD(V_EmpList(i).v_title,15,' ')||
                        RPAD(V_EmpList(i).v_start_date,15,' ')||
                        (V_EmpList(i).v_end_date));


    
    END LOOP;
   DBMS_OUTPUT.PUT_LINE('==================================');
   
 

END;

