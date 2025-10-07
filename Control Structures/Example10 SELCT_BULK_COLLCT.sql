--Display last name, department name : ALL EMPLOYEES
--FIRST CREATE A RECORD because the info comes from two different tables

SET SERVEROUTPUT ON
SET VERIFY OFF
DECLARE
    TYPE T_EmpRec is RECORD(
        V_Lastname EMPLOYEE.LAST_NAME%TYPE,
        V_DepName DEPARTMENT.NAME%TYPE);
    
    TYPE T_EmpList is TABLE OF T_EmpRec;
    V_EmpList T_EmpList;

BEGIN
    SELECT LAST_NAME, NAME BULK COLLECT INTO V_EmpList
    FROM EMPLOYEE
    JOIN DEPARTMENT USING (department_id);

    DBMS_OUTPUT.PUT_LINE('==================================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME         DEPARTMENT NAME');
    DBMS_OUTPUT.PUT_LINE('==================================');
    
    FOR i IN V_EmpList.FIRST..V_EmpList.LAST LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(V_EmpList(i).V_Lastname,15,' ')||
                        (V_EmpList(i).V_DepName));


    
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('==================================');
    END;