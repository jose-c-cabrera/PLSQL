DECLARE 
TYPE t_room_type is table of varchar2(20) index by BINARY_INTEGER;
v_room_type t_room_type;
v_counter number :=1;
v_room_desc varchar(20);
v_floor_number number;

BEGIN
    v_room_type(0):= 'Computer Science';
    v_room_type(1):= 'Fashion';
    v_room_type(2):='Management';

    WHILE v_counter <=29 LOOP
          v_room_desc:='Room_' || v_counter;
          v_floor_number:= trunc(v_counter/10);
          insert into CLASSROOM VALUES (v_counter, v_room_desc, v_floor_number, v_room_type(v_floor_number));
          COMMIT;
          v_counter:=v_counter+1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('DATA WAS ADDED SUCCESFULLY');
    
EXCEPTION
 WHEN DUP_VAL_ON_INDEX THEN
    DBMS_OUTPUT.PUT_LINE('DATA IS ALREADY INSERTED.');
END;

-- SELECT * from CLASSROOM