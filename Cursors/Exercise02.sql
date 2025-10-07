SET SERVEROUTPUT ON
SET VERIFY OFF
ACCEPT S_STATE PROMPT 'ENTER THE STATE: '
DECLARE
v_state CUSTOMER.STATE%type := '&S_STATE';

    CURSOR C_STA 
    IS SELECT CUSTOMER_ID, NAME, ADDRESS, CITY
    FROM CUSTOMER
    WHERE STATE = v_state; 


v_customer_id CUSTOMER.CUSTOMER_ID%type;
v_name CUSTOMER.NAME%type;
v_address CUSTOMER.ADDRESS%type;
v_city CUSTOMER.CITY%type;

BEGIN
    Open C_STA;
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID     NAME     ADDRESS    CITY');
    DBMS_OUTPUT.PUT_LINE('==============================================');

    FETCH C_STA INTO v_customer_id, v_name, v_address, v_city;
    WHILE       C_STA% FOUND            LOOP

    DBMS_OUTPUT.PUT_LINE(RPAD(v_customer_id,15,' ')||
                            RPAD(v_name,10,' ') ||
                            RPAD(v_address,15,' ') ||
                            v_city);
    
    FETCH C_STA INTO v_customer_id, v_name, v_address, v_city;
    END LOOP;
    close C_STA;

END;