SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_CUSTID PROMPT 'ENTER CUSTOMER ID: '
DECLARE
v_custid customer.customer_id%type;
v_name customer.name%type;
v_address customer.address%type;
v_phone customer.phone_number%type;
v_limit customer.credit_limit%type;
v_state customer.state%type;
v_percentage number;
v_newlimit number;

BEGIN
    v_custid:='&S_CUSTID';
    SELECT NAME, ADDRESS, PHONE_NUMBER, CREDIT_LIMIT, STATE
    INTO v_name, v_address, v_phone, v_limit, v_state
    FROM CUSTOMER
    WHERE customer_id=v_custid;

    CASE v_state
        WHEN 'CA' THEN v_percentage:=0.04;
        WHEN 'MA' THEN v_percentage:=-0.03;
        WHEN 'MN' THEN v_percentage:=-0.03;
        WHEN 'TX' THEN v_percentage:=0.02;
        ELSE v_percentage:=0;
    END CASE;
    
    v_newlimit := v_limit+(v_limit*v_percentage);

    UPDATE CUSTOMER
    SET CREDIT_LIMIT= v_newlimit
    WHERE CUSTOMER_ID =v_custid;
    

    DBMS_OUTPUT.PUT_LINE('The customer: '||v_name|| ' with address ' || v_address || ' and phone number '
                        ||v_phone|| ' had a limit of ' || v_limit || 'and now its of ' || v_newlimit);

EXCEPTION
WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The customer with the id: ' ||v_custid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
