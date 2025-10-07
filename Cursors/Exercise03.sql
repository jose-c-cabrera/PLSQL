SET SERVEROUTPUT ON
SET VERIFY OFF
ACCEPT S_STATE PROMPT 'ENTER THE STATE: '
DECLARE
v_state CUSTOMER.STATE%type := '&S_STATE';

    CURSOR C_STA 
    IS SELECT CUSTOMER_ID, NAME, ADDRESS, CITY
    FROM CUSTOMER
    WHERE STATE = v_state;
    --NO NEED TO DECLARE VARIABLES FOR THE CURSOR IN THE FORLOOP

BEGIN
    --NO NEED TO OPEN THE CURSOR
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID     NAME     ADDRESS    CITY');
    DBMS_OUTPUT.PUT_LINE('==============================================');

    FOR cur_rec in C_STA LOOP
    
    DBMS_OUTPUT.PUT_LINE(RPAD(cur_rec.customer_id,15,' ')
                        ||RPAD(cur_rec.name,10,' ')   
                        ||RPAD(cur_rec.address,16,' ')
                        ||cur_rec.city);

    END LOOP;

    --open, fetch, close is executed implicitly in the for loop cursor
END;