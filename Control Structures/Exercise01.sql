SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_ORDID PROMPT 'ENTER THE ORDER ID: '
ACCEPT S_ITEMID PROMPT 'ENTER THE ITEM ID: '

DECLARE
v_ordid item.order_id%type;
v_itemid item.item_id%type;
v_quantity item.quantity%type;
v_total item.total%type;
v_disc number;
v_discamount number;


BEGIN
    v_ordid:=&S_ORDID;
    v_itemid:=&S_ITEMID;
    
    SELECT ORDER_ID, ITEM_ID, QUANTITY, TOTAL
    INTO v_ordid, v_itemid, v_quantity, v_total 
    FROM ITEM
    WHERE ORDER_ID =v_ordid AND ITEM_ID =v_itemid;

    IF v_quantity >=50  THEN 
    v_disc:=0.20;
    ELSIF v_quantity >20 THEN 
    v_disc:=0.15;
    ELSIF v_quantity >10 THEN
    v_disc:=0.10;
    ELSE 
    v_disc:=0.05;
    END IF;

    v_discamount := v_total*v_disc;

    UPDATE ITEM
    SET TOTAL = TOTAL-(TOTAL*v_disc)
    WHERE ORDER_ID = v_ordid AND ITEM_ID = v_itemid;
    
        DBMS_OUTPUT.PUT_LINE('===============================');
        DBMS_OUTPUT.PUT_LINE('The price of the item ' || v_itemid || ' in the order ' || v_ordid || 
                        ' that has the total items of ' || v_quantity || ' and the receipt is of '|| v_total||
                        ' has recieved a discount of ' ||(v_disc) || 'and the discount amount is ' || v_discamount);

        
EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The employee with the id: ' ||v_ordid|| ' AND ' || v_itemid || ' doesnt exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;