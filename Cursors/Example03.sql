SET SERVEROUTPUT ON
SET VERIFY OFF
DECLARE
    CURSOR C_EMP 
    IS SELECT LAST_NAME, SALARY, DEPARTMENT_ID, NAME
    FROM EMPLOYEE
    JOIN DEPARTMENT USING (DEPARTMENT_ID); 
    --NO NEED TO DECLARE VARIABLES FOR THE CURSOR IN THE FORLOOP

BEGIN
    --NO NEED TO OPEN THE CURSOR
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('LAST NAME     SALARY     DEPARTMENT ID    NAME');
    DBMS_OUTPUT.PUT_LINE('==============================================');
    FOR cur_rec in C_EMP LOOP
    
    DBMS_OUTPUT.PUT_LINE(RPAD(cur_rec.last_name,15,' ')
                        ||RPAD(cur_rec.salary,10,' ')   
                        ||RPAD(cur_rec.department_id,16,' ')
                        ||cur_rec.name);

    END LOOP;

    --open, fetch, close is executed implicitly in the for loop cursor
END;