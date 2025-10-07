SET SERVEROUTPUT ON
PROMPT ============================
ACCEPT S_ORDID PROMPT 'ENTER THE order ID: '
DECLARE
v_customerid SALES_ORDER.CUSTOMER_ID%type;
v_orddate   SALES_ORDER.ORDER_DATE%type;
v_shipdate SALES_ORDER.SHIP_DATE%type;
v_total SALES_ORDER.TOTAL%type;
v_ordid SALES_ORDER.ORDER_ID%type;
BEGIN
    v_ordid:='&S_ORDID';
    SELECT CUSTOMER_ID, ORDER_DATE, SHIP_DATE, TOTAL
    INTO v_customerid, v_orddate, v_shipdate, v_total
    FROM SALES_ORDER
    WHERE ORDER_ID = v_ordid;

    DBMS_OUTPUT.PUT_LINE('==================================');
    DBMS_OUTPUT.PUT_LINE('CUSTOMER ID: '||v_customerid);
    DBMS_OUTPUT.PUT_LINE('ORDER DATE: '|| v_orddate);
    DBMS_OUTPUT.PUT_LINE('SHIP DATE: '|| v_shipdate);
    DBMS_OUTPUT.PUT_LINE('TOTAL: '|| v_total);
    DBMS_OUTPUT.PUT_LINE('==================================');

EXCEPTION
        WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('THE ORDER ID WITH ORDER' || v_ordid || ' DOESNT EXIST');
        WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR');
END;