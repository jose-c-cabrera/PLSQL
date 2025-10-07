SET SERVEROUTPUT ON 
PROMPT ==========================
ACCEPT S_GRADID PROMPT 'ENTER THE GRADE ID: '

DECLARE 
r_grade SALARY_GRADE%rowtype;
v_gradid SALARY_GRADE.GRADE_ID%type;

BEGIN
    v_gradid:= '&S_GRADID';
    SELECT * 
    INTO r_grade
    FROM SALARY_GRADE
    WHERE GRADE_ID = v_gradid;

    DBMS_OUTPUT.PUT_LINE('======================================');
    DBMS_OUTPUT.PUT_LINE('GRADE ID: ' || v_gradid);
    DBMS_OUTPUT.PUT_LINE('HIGHER SALARY: ' ||r_grade.UPPER_BOUND);
    DBMS_OUTPUT.PUT_LINE('LOWER SALARY: '|| r_grade.LOWER_BOUND);
    DBMS_OUTPUT.PUT_LINE('======================================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('The grade level with the id: '|| v_gradid || 'doesn''t exist');
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE(SQLERRM);

END;