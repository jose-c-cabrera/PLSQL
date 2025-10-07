CREATE OR REPLACE FUNCTION GET_MANAGER_NAME (P_EMPID EMPLOYEE.EMPLOYEE_ID%TYPE)  
RETURN VARCHAR2  
IS  
    V_MLASTNAME EMPLOYEE.LAST_NAME%TYPE;  
BEGIN  

    WITH X AS (  
        SELECT employee_id, last_name, manager_id  
        FROM employee  
    )  
    SELECT X.last_name  
    INTO V_MLASTNAME  
    FROM employee E  
    LEFT JOIN X ON E.manager_id = X.employee_id  
    WHERE E.employee_id = P_EMPID;  
 
    RETURN V_MLASTNAME;  

EXCEPTION  
    WHEN NO_DATA_FOUND THEN  
        RETURN 'NO MANAGER';  
    WHEN OTHERS THEN  
        RETURN 'ERROR';  
END;