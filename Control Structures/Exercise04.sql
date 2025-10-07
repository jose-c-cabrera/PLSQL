SET SERVEROUTPUT ON 
ACCEPT S_NB PROMPT 'Enter a number:  '

DECLARE
v_nb number;
v_counter number:=1;

BEGIN
    v_nb:='&S_NB';

    DBMS_OUTPUT.PUT_LINE('Numbers divisible by both 3 and 5:');
    
    LOOP
        IF mod(v_counter, 3 )=0 AND mod(v_counter, 5 )=0 THEN 
        DBMS_OUTPUT.PUT_LINE(v_counter);
        END IF;
        v_counter:=v_counter+1;

        EXIT WHEN v_counter > v_nb;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=======================');
  

EXCEPTION
 WHEN OTHERS THEN 
    DBMS_OUTPUT.PUT_LINE('Error you didnt enter a number.');
END;