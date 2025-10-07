SET SERVEROUTPUT ON 
ACCEPT S_NB PROMPT 'Enter a number:  '

DECLARE
v_nb number;
v_counter number:=1;
v_total_remainder number:=0;

BEGIN
    v_nb:='&S_NB';
    LOOP
        IF mod(v_nb, v_counter)=0 THEN 
        v_total_remainder:=v_total_remainder+1;
        END IF;
        v_counter:=v_counter+1;

        EXIT WHEN v_counter >v_nb;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('=======================');
    IF v_total_remainder = 2 THEN 
    DBMS_OUTPUT.PUT_LINE('The number '|| v_nb || ' is a prime number.');
    ELSE
    DBMS_OUTPUT.PUT_LINE('The number '|| v_nb || ' is NOT a prime number.');
    END IF;

EXCEPTION
 WHEN OTHERS THEN 
    DBMS_OUTPUT.PUT_LINE('Error you didnt enter a number.');
END;