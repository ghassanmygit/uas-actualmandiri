-- SOAL 1 (Bobot 10%): Nama Departemen & Total Biaya Gaji Bulanan
SELECT d.department_name,
       SUM(e.salary) AS monthly_cost
FROM departments d
JOIN employees e
  ON d.department_id = e.department_id
GROUP BY d.department_name
ORDER BY d.department_name ASC;

-- SOAL 2 (Bobot 10%): Filter Total Biaya Gaji 15.000 - 31.000 & Urutkan
SELECT d.department_name,
       SUM(e.salary) AS monthly_cost
FROM departments d
JOIN employees e
  ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING SUM(e.salary) BETWEEN 15000 AND 31000
ORDER BY monthly_cost ASC;

-- SOAL 3 (Bobot 15%): Nama Karyawan, Jabatan, Rentang Gaji Job, & Gaji Karyawan
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       j.job_title,
       j.min_salary || '-' || j.max_salary AS salary_range,
       e.salary
FROM employees e
JOIN jobs j
  ON e.job_id = j.job_id
ORDER BY e.employee_id ASC;

-- SOAL 4 (Bobot 25%): Departemen, ID Manajer, Nama Belakang Manajer, & Rata-rata Gaji
SELECT d.department_name,
       d.manager_id,
       m.last_name AS manager_name,
       ROUND(AVG(e.salary)) AS average_salary
FROM departments d
JOIN employees m
  ON d.manager_id = m.employee_id
JOIN employees e
  ON d.department_id = e.department_id
GROUP BY d.department_name, d.manager_id, m.last_name
ORDER BY d.department_name ASC;

-- SOAL 5 (Bobot 40%): Hierarchical Query (Tree-Walking) Mulai Employee ID 100
SELECT last_name AS employee_last_name,
       PRIOR last_name AS manager_last_name,
       LEVEL AS position
FROM employees
START WITH employee_id = 100
CONNECT BY PRIOR employee_id = manager_id;