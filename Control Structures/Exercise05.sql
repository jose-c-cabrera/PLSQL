--CREATE TABLE CLASSROOM(
   -- ROOM_NUM NUMBER(2) PRIMARY KEY,
    --ROOM_DESC VARCHAR(20),
    --FLOOR_NUM NUMBER(1),
    --ROOM_TYPE VARCHAR(20)
--)

DECLARE
v_counter number:=1;
v_room_num number(2);
v_room_name varchar(20);
v_floor_num number(1);
v_room_type varchar(20);

BEGIN

    WHILE v_counter <=29 LOOP
    v_room_num := v_counter;
    
    v_room_name := 'ROOM_'||v_counter;

    IF v_counter <= 9  THEN 
    v_floor_num := 0;  
    v_room_type := 'Computer Science';
    ELSIF v_counter >9 AND v_counter <=19 THEN 
    v_floor_num :=1;
     v_room_type := 'Fashion';
    ELSE  v_floor_num :=2;
    v_room_type := 'Management';
    END IF;
    INSERT INTO CLASSROOM VALUES (v_counter, v_room_name, v_floor_num, v_room_type);
    v_counter:=v_counter+1;
    
    END LOOP;

DBMS_OUTPUT.PUT_LINE('DATA WAS ADDED SUCCESFULLY');

EXCEPTION  
    WHEN DUP_VAL_ON_INDEX THEN
    DBMS_OUTPUT.PUT_LINE('DATA IS ALREADY INSERTED.');
END;