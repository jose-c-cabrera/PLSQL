SET SERVEROUTPUT ON
SET VERIFY OFF


ACCEPT P_DATE1 CHAR FORMAT 'YYYY-MM-DD' PROMPT 'Enter the start date (YYYY-MM-DD): ';
ACCEPT P_DATE2 CHAR FORMAT 'YYYY-MM-DD' PROMPT 'Enter the end date (YYYY-MM-DD): ';

DECLARE
    V_FLAG VARCHAR2(1);
BEGIN

    DisplayProductPrice(
        P_DATE1 = TO_DATE('&P_DATE1', 'YYYY-MM-DD'), 
        P_DATE2 = TO_DATE('&P_DATE2', 'YYYY-MM-DD'), 
        P_FLAG = V_FLAG
    );


    DBMS_OUTPUT.PUT_LINE('Flag: ' || V_FLAG);

    IF V_FLAG = 'Y' THEN
        DBMS_OUTPUT.PUT_LINE('Products were found.');
    ELSIF V_FLAG = 'N' THEN
        DBMS_OUTPUT.PUT_LINE('No products found.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('An error occurred.');
    END IF;
END;
