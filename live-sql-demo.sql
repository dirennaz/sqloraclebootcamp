--DEPARTMAN ID VE İSİMLERİNİ LİSTELE
SELECT DEPARTMENT_ID,DEPARTMENT_NAME FROM HR.DEPARTMENTS;

--IT DEPARTMANINDAKİ ÇALIŞANLARI MAAŞLARINA GÖRE AZALAN SIRADA LİSTELE
SELECT employee_id,
       first_name,
       last_name,
       job_id,
       salary
FROM hr.EMPLOYEES
WHERE department_id = 60  -- IT departmanı
ORDER BY salary DESC;

--HER ÇALIŞANIN DEPARTMAN VE LOKASYON BİLGİLERİNİ LİSTELE
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       d.department_name,
       l.city AS location
FROM HR.employees e
JOIN HR.departments d ON e.department_id = d.department_id
JOIN HR.locations l ON d.location_id = l.location_id
ORDER BY e.employee_id; 

--DEPARTMAN BAZINDA ORTALAMA MAAŞ VE ÇALIŞAN SAYISI MAAŞLARI AZALAN SIRAYLA LİSTELE
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       ROUND(AVG(e.salary), 2) AS average_salary
FROM HR.employees e
JOIN HR.departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY average_salary DESC;

--ORTALAMA MAAŞI 8000 ÜZERİNDE OLANLARI AZALAN SIRADA LİSTELE
SELECT d.department_name,
       ROUND(AVG(e.salary), 2) AS average_salary
FROM HR.employees e
JOIN HR.departments d ON e.department_id = d.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 8000
ORDER BY average_salary DESC;

--EN YÜKSEK MAAŞI ALAN ÇALIŞANLAR
SELECT employee_id,
       first_name,
       last_name,
       salary
FROM hr.employees
WHERE salary = (SELECT MAX(salary) FROM hr.employees);

--DEPARTMAN ORTALAMA MAAŞINDAN YÜKSEK ALAN ÇALIŞANLARI LİSTELE
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       e.salary,
       e.department_id
FROM HR.employees e
WHERE e.salary > (
    SELECT AVG(salary)
    FROM HR.employees
    WHERE department_id = e.department_id
)
ORDER BY e.department_id, e.salary DESC;

--EN FAZLA ÇALIŞANA SAHİP DEPARTMANI BUL
SELECT department_id, employee_count
FROM (
    SELECT department_id,
           COUNT(*) AS employee_count
    FROM HR.employees
    GROUP BY department_id
    ORDER BY employee_count DESC
)
WHERE ROWNUM = 1;

--MAAŞ<5000 VE MAAŞ>15000 OLAN ÇALIŞANLARI TEK BİR TABLODA LİSTELE
SELECT employee_id,
       first_name,
       last_name,
       salary,
       'Low Salary' AS category
FROM HR.employees
WHERE salary < 5000

UNION

SELECT employee_id,
       first_name,
       last_name,
       salary,
       'High Salary' AS category
FROM HR.employees
WHERE salary > 15000
ORDER BY salary;

--DEPARTMAN BAZINDA SIRALAMA-HER DEP. AYRI MAAŞA GÖRE AZALAN SIRADA
SELECT employee_id,
       first_name,
       last_name,
       department_id,
       salary,
       ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY salary DESC) AS salary_rank
FROM HR.employees;

--PRİM ORANI-COMMISSION_PCT NULL OLANLARI 0 İLE DEĞİŞTİR
SELECT employee_id,
       first_name,
       last_name,
       salary,
       NVL(commission_pct, 0) AS commission
FROM HR.employees
ORDER BY salary DESC;