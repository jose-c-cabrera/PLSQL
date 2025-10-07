SET SERVEROUTPUT ON
SET VERIFY OFF
DECLARE
TYPE T_EmpList is table of employee%rowtype;
V_EmpList T_EmpList;
v_sum_salary number:=0;

BEGIN
    SELECT * BULK COLLECT INTO V_EmpList
    FROM EMPLOYEE;

    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME      SALARY     DEPARTMENT ID');
    DBMS_OUTPUT.PUT_LINE('=========================================');
    
    FOR i IN V_EmpList.FIRST..V_EmpList.LAST LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(V_EmpList(i).last_name,15,' ')
                       ||(RPAD(V_EmpList(i).salary,15,' ')
                       || V_EmpList(i).department_id));
    
    v_sum_salary:=v_sum_salary+V_EmpList(i).salary;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('The sum of salary is: '|| v_sum_salary);
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
