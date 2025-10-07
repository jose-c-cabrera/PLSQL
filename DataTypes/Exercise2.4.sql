SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_CUSTID PROMPT 'ENTER THE CUSTOMER ID: '
DECLARE
TYPE t_cust_table IS TABLE OF VARCHAR(20) INDEX BY BINARY_INTEGER;
v_cust_table t_cust_table;
v_custid customer.customer_id%type;
BEGIN
    v_custid:='&S_CUSTID';
        SELECT NAME, STATE, PHONE_NUMBER, SALESPERSON_ID
        INTO v_cust_table(0), v_cust_table(1), v_cust_table(2), v_cust_table(3)
        FROM CUSTOMER
        WHERE CUSTOMER_ID = v_custid;
        
    DBMS_OUTPUT.PUT_LINE('===========================');
    DBMS_OUTPUT.PUT_LINE('NAME: '||v_cust_table(0));
    DBMS_OUTPUT.PUT_LINE('STATE: '||v_cust_table(1));
    DBMS_OUTPUT.PUT_LINE('PHONE NUMBER: '||v_cust_table(2));
    DBMS_OUTPUT.PUT_LINE('SALES PERSON ID: '||v_cust_table(3));
    DBMS_OUTPUT.PUT_LINE('===========================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The customer with the id: '|| v_custid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('ERROR');
END;