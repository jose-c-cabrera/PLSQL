--CREATE TABLE DEPT(
  -- DEPT_NUM NUMBER(2) PRIMARY KEY,
   --DEPT_NAME VARCHAR(20),
   --DEPT_LOC VARCHAR(20),
  -- DEPT_TYPE VARCHAR(20)
--)
DECLARE 

v_dept_name varchar(20);
v_dept_loc varchar(20);
v_dept_type varchar(20);

BEGIN

   FOR v_dept_num in 1..18 LOOP
          v_dept_name:='Dept.' || v_dept_num;

          IF mod(v_dept_num, 2)=0 AND mod(v_dept_num, 3)=0 THEN 
          v_dept_loc:= 'Brossard';
          ELSIF mod(v_dept_num, 3) = 0 THEN
          v_dept_loc:= 'Laval';
          ELSIF mod(v_dept_num, 2) = 0 THEN
          v_dept_loc:= 'Montreal';
          ELSE v_dept_loc:= 'Brossard';
          END IF;

          IF v_dept_num <= 6 THEN 
          v_dept_type := 'Finance';
          ELSIF v_dept_num > 6 AND v_dept_num<=12 THEN 
          v_dept_type:='Production';
          ELSE v_dept_type:= 'Accounting';
          END IF;


          
          insert into DEPT VALUES (v_dept_num, v_dept_name, v_dept_loc, v_dept_type);
          COMMIT;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('DATA WAS ADDED SUCCESFULLY');
    
EXCEPTION
 WHEN DUP_VAL_ON_INDEX THEN
    DBMS_OUTPUT.PUT_LINE('DATA IS ALREADY INSERTED.');
END;

--select * from DEPT