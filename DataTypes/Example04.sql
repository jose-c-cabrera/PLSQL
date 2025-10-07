SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_LOCID PROMPT 'ENTER THE LOCATION ID: '
DECLARE 
r_location location%rowtype;
v_locid location.location_id%type;

BEGIN
    v_locid:= '&S_LOCID';
    SELECT *
    INTO r_location 
    FROM LOCATION
    WHERE location_id = v_locid;
    
    DBMS_OUTPUT.PUT_LINE('======================================');
    DBMS_OUTPUT.PUT_LINE('LOCATION ID: ' || r_location.location_id);
    DBMS_OUTPUT.PUT_LINE('REGIONAL GROUP: '|| r_location.regional_group);
    DBMS_OUTPUT.PUT_LINE('======================================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The location with the id: '|| v_locid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('ERROR');

END;