--CREATE TABLE ROOM(
    --ROOM_NUM NUMBER(2) PRIMARY KEY,
   -- ROOM_NAME VARCHAR(20)
--)
DECLARE
v_counter number:=1;
v_room_name varchar(20);

BEGIN
    WHILE v_counter <=20 LOOP
    v_room_name := 'ROOM_'||v_counter;
    INSERT INTO ROOM VALUES (v_counter, v_room_name);
    v_counter:=v_counter+1;
    END LOOP;
EXCEPTION  
    WHEN DUP_VAL_ON_INDEX THEN
    DBMS_OUTPUT.PUT_LINE('DATA IS ALREADY INSERTED.');
END;
--SELECT * FROM ROOM;