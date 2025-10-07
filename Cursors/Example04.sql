SET SERVEROUTPUT ON
SET VERIFY OFF
ACCEPT S_STATE PROMPT 'ENTER THE STATE: '

DECLARE
V_STATE CUSTOMER.STATE%TYPE;
V_CUSTOMER_ID CUSTOMER.CUSTOMER_ID%TYPE;
V_NAME CUSTOMER.NAME%TYPE;
V_ADDRESS CUSTOMER.ADDRESS%TYPE;
V_CITY CUSTOMER.CITY%TYPE;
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
    OPEN C_CUST(V_STATE_IN);

    DBMS_OUTPUT.PUT_LINE('===============================================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID       NAME        ADDRESS         CITY        STATE');
    DBMS_OUTPUT.PUT_LINE('===============================================================');

    LOOP
            FETCH C_CUST INTO V_CUSTOMER_ID, V_NAME, V_ADDRESS, V_CITY, V_STATE_OUT;
            EXIT WHEN C_CUST%notfound;
            DBMS_OUTPUT.PUT_LINE(RPAD(V_CUSTOMER_ID,6,' ')
                                ||RPAD(V_NAME, 20, ' ')
                                ||RPAD(V_ADDRESS, 30, ' ')
                                ||RPAD(V_CITY, 30, ' ')
                                ||V_STATE_OUT);
    END LOOP;
    CLOSE C_CUST;
EXCEPTION WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('THE STATE ' || V_STATE_IN || ' DOESNT EXIST');
END;