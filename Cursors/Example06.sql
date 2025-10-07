SET SERVEROUTPUT ON
SET VERIFY OFF
ACCEPT S_STATE PROMPT 'ENTER THE STATE: '

DECLARE
V_STATE_IN CUSTOMER.STATE%TYPE;
V_STATE_OUT CUSTOMER.STATE%TYPE;
    CURSOR C_CUST (p_state IN customer.state%type) 
    IS 
        SELECT CUSTOMER_ID, NAME, ADDRESS, CITY, STATE
        FROM CUSTOMER
        WHERE UPPER (STATE) = UPPER(p_state);
BEGIN
V_STATE_IN:= '&S_STATE';
select distinct state into V_STATE_OUT
FROM CUSTOMER 
WHERE UPPER(STATE) = UPPER(V_STATE_IN);
--LOOP

    DBMS_OUTPUT.PUT_LINE('===============================================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID       NAME        ADDRESS         CITY        STATE');
    DBMS_OUTPUT.PUT_LINE('===============================================================');

            
    FOR cus_rec in C_CUST(V_STATE_IN) LOOP
            DBMS_OUTPUT.PUT_LINE(RPAD(cus_rec.CUSTOMER_ID,6,' ')
                                ||RPAD(cus_rec.NAME, 20, ' ')
                                ||RPAD(cus_rec.ADDRESS, 30, ' ')
                                ||RPAD(cus_rec.CITY, 30, ' ')
                                || cus_rec.STATE);
    END LOOP;
    
EXCEPTION WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('THE STATE ' || V_STATE_IN || ' DOESNT EXIST');
END;