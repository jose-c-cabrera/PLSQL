SET SERVEROUTPUT ON
SET VERIFY OFF
DECLARE
    CURSOR C_EMP 
    IS SELECT CUSTOMER_ID, NAME, CITY, STATE
    FROM CUSTOMER; 
v_custid customer.customer_id%type;
v_name customer.name%type;
v_city customer.CITY%type;
v_state customer.state%type;

BEGIN
    OPEN C_EMP;
    DBMS_OUTPUT.PUT_LINE('=====================================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID         NAME          CITY        STATE');
    DBMS_OUTPUT.PUT_LINE('=====================================================');

    
    LOOP
        FETCH C_EMP INTO v_custid, v_name, v_city, v_state;
        EXIT WHEN C_EMP%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE(RPAD(v_custid,15,' ')||
                            RPAD(v_name,15,' ') ||
                            RPAD(v_city,15,' ') ||
                            v_state);

    END LOOP;
    close C_EMP;

END;