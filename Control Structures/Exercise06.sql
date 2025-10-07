--CREATE TABLE MULTIPLY(
--NB1 NUMBER(2),
  -- NB2 NUMBER(2),
   --RES NUMBER(3)
--)
SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_NB2 PROMPT 'ENTER A NUMBER ID: '
DECLARE 
v_nb2 number;
v_result number;

BEGIN
   v_nb2:= '&S_NB2';
   FOR v_nb1 in 1..10 LOOP
          v_result:= v_nb1 * v_nb2 ;
          insert into MULTIPLY VALUES (v_nb1, v_nb2, v_result);
          COMMIT;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('DATA WAS ADDED SUCCESFULLY');
    
EXCEPTION
 WHEN DUP_VAL_ON_INDEX THEN
    DBMS_OUTPUT.PUT_LINE('DATA IS ALREADY INSERTED.');
END;

select * from MULTIPLY;