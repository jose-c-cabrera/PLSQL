SET SERVEROUTPUT ON 
ACCEPT S_NB PROMPT 'Enter a number:  '

DECLARE
v_sum number:=0;
v_count number:=1;
v_nb number;

BEGIN
    v_nb:='&S_NB';
    LOOP
        v_sum:=v_sum+v_count;
        v_count:=v_count+1;
        EXIT WHEN v_count > v_nb;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('============================');
    DBMS_OUTPUT.PUT_LINE('The sum of numbers from 1 to '|| v_nb || ' is ' || v_sum);
    DBMS_OUTPUT.PUT_LINE('============================');

EXCEPTION
    WHEN OTHERS THEN 
    DBMS_OUTPUT.PUT_LINE('Error you didnt enter a number.');
END;