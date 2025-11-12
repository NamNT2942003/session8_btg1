DROP SCHEMA IF EXISTS btg1 CASCADE;
CREATE SCHEMA btg1;
SET search_path TO btg1;

CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           emp_name VARCHAR(100),
                           job_level INT,
                           salary NUMERIC
);
INSERT INTO employees (emp_name, job_level, salary)
VALUES
    ('Alice Smith', 1, 50000.00),
    ('Bob Johnson', 2, 65000.00),
    ('Charlie Brown', 1, 52000.00),
    ('David Lee', 3, 80000.00),
    ('Emily White', 2, 68000.00);

CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT,
    OUT p_new_salary NUMERIC)
LANGUAGE plpgsql
AS $$
    DECLARE v_level INT;
            v_salary NUMERIC;
    BEGIN
        SELECT e.job_level,e.salary INTO v_level,v_salary
        FROM employees e
        WHERE e.emp_id = p_emp_id;

        IF v_level = 1 then
             p_new_salary = v_salary *1.05;
            ELSEIF v_level =2 then
                p_new_salary = v_salary *1.1;
            ELSE
                p_new_salary = v_salary *1.15;
        end if;

         UPDATE employees
         SET salary = p_new_salary
         WHERE emp_id =p_emp_id
        ;
    end;
    $$;

DO $$
    DECLARE new_salary NUMERIC;
            emp_id INT;
    BEGIN
        emp_id :=1;

        call adjust_salary(emp_id,new_salary);
        RAISE NOTICE 'Đã cập nhật lương cho NV %, lương mới là: %', emp_id, new_salary;
    end;
    $$




