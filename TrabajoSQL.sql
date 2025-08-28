use employees;
-- 1 Conteo General: ¿Cuántos empleados hay en total en la base de datos?
SELECT COUNT(*) AS empleados_total FROM employees;

-- 2 Salarios Extremos: ¿Cuál es el salario más alto y el salario más bajo que se ha pagado en la historia de la empresa?
SELECT MIN(salary) AS salario_minimo, MAX(salary) AS salario_maximo FROM salaries;

-- 3 Promedio Salarial: ¿Cuál es el salario promedio de todos los empleados?
select avg (salary) as salario_promedio from salaries;

-- 4 Agrupación por Género: Genera un reporte que muestre cuántos empleados hay de cada género (M y F).
SELECT gender, COUNT(*) AS cantidad FROM employees GROUP BY gender;

-- 5 Conteo de Cargos: ¿Cuántos empleados han ostentado cada cargo (title) a lo largo del tiempo? Ordena los resultados del cargo más común al menos común.
SELECT title, COUNT(*) AS cantidad FROM titles GROUP BY title ORDER BY cantidad DESC;

-- 6 Filtro de Grupos con HAVING: Muestra los cargos que han sido ocupados por más de 75,000 personas.
SELECT title, COUNT(*) AS cantidad FROM titles GROUP BY title HAVING COUNT(*) > 75000;

-- 7 Agrupación Múltiple: ¿Cuántos empleados masculinos y femeninos hay por cada cargo?
SELECT title, gender, COUNT(*) AS cantidad FROM employees e JOIN titles t ON e.emp_no = t.emp_no GROUP BY title, gender ORDER BY title, gender;

-- SECCION 2
-- 8 Nombres de Departamentos: Muestra una lista de todos los empleados (emp_no, first_name) junto al nombre del departamento en el que trabajan actualmente.
SELECT e.emp_no, e.first_name, d.dept_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE de.to_date = '9999-01-01';

-- 9 Empleados de un Departamento Específico: Obtén el nombre y apellido de todos los empleados que trabajan en el departamento de "Marketig".
SELECT e.first_name, e.last_name FROM employees e JOIN dept_emp de ON e.emp_no = de.emp_no JOIN departments d ON de.dept_no = d.dept_no WHERE d.dept_name = 'Marketing' AND de.to_date = '9999-01-01';

 -- 10 Gerentes Actuales: Genera una lista de los gerentes de departamento(managers) actuales, mostrando su número de empleado, nombre completo y el nombre del departamento que dirigen.
 SELECT dm.emp_no, e.first_name, e.last_name, d.dept_name FROM dept_manager dm JOIN employees e ON dm.emp_no = e.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE dm.to_date = '9999-01-01';
 
 -- 11 Salario por Departamento: Calcula el salario promedio actual para cada departamento. El reporte debe mostrar el nombre del departamento y su salario promedio.
 SELECT d.dept_name, AVG(s.salary) AS salario_promedio FROM departments d JOIN dept_emp de ON d.dept_no = de.dept_no JOIN salaries s ON de.emp_no = s.emp_no WHERE de.to_date = '9999-01-01' AND s.to_date = '9999-01-01' GROUP BY d.dept_name;
 
 -- 12 Historial de Cargos de un Empleado: Muestra todos los cargos que ha tenido el empleado número 10006, junto con las fechas de inicio y fin de cada cargo.
 SELECT title, from_date, to_date FROM titles WHERE emp_no = 10006;
 
-- 13 Departamentos sin Empleados (LEFT JOIN): ¿Hay algún departamento que no tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT JOIN).
SELECT d.dept_name FROM departments d LEFT join dept_emp de ON d.dept_no = de.dept_no WHERE de.emp_no IS NULL;

-- 14 Salario Actual del Empleado: Obtén el nombre, apellido y el salario actual de todos los empleados.
SELECT e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01';

-- Seccion 3 SubConsultas
-- 15 Salarios por Encima del Promedio: Encuentra a todos los empleados cuyo salario actual es mayor que el salario promedio de toda la empresa.
SELECT e.emp_no, e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01' AND s.salary > (SELECT AVG(salary) FROM salaries);

-- 16 Nombres de los Gerentes: Usando una subconsulta con IN, muestra el nombre y apellido de todas las personas que son o han sido gerentes de un departamento.
SELECT e.first_name, e.last_name FROM employees e WHERE e.emp_no IN (SELECT emp_no FROM dept_manager);

-- 17 Empleados que no son Gerentes: Encuentra a todos los empleados que nunca han sido gerentes de un departamento, usando NOT IN.
SELECT e.first_name, e.last_name FROM employees e WHERE e.emp_no NOT IN (SELECT emp_no FROM dept_manager);

-- 18 Último Empleado Contratado: ¿Quién es el último empleado que fue contratado? Muestra su nombre completo y fecha de contratación.
SELECT first_name, last_name, hire_date FROM employees ORDER BY hire_date DESC LIMIT 1;

-- 19 Jefes del Departamento de "Development": Obtén los nombres de todos los gerentes que han dirigido el departamento de "Development".
SELECT e.first_name, e.last_name FROM employees e JOIN dept_manager dm ON e.emp_no = dm.emp_no JOIN departments d ON dm.dept_no = d.dept_no WHERE d.dept_name = 'Development';

-- 20 Empleados con el Salario Máximo: Encuentra al empleado (o empleados) que tiene el salario más alto registrado en la tabla de salarios. 
SELECT e.first_name, e.last_name, s.salary FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.salary = (SELECT MAX(salary) FROM salaries);

-- Seccion 4 Funciones avanzadas 
-- 21 Nombres Completos: Muestra una lista de los primeros 100 empleados con su nombre y apellido combinados en una sola columna llamada nombre_completo.
 SELECT CONCAT ( first_name, ' ', last_name) AS nombre_completo FROM employees LIMIT 100;
 
 -- 22 Antigüedad del Empleado: Calcula la antigüedad en años de cada empleado(desde hire_date hasta la fecha actual). Muestra el número de empleado y su antigüedad.
 SELECT emp_no, TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS antiguedad_anios FROM employees;
 
 -- 23 Categorización de Salarios con CASE: Clasifica los salarios actuales de los empleados en tres categorías:o 'Bajo': si es menor a 50,000.o 'Medio': si está entre 50,000 y 90,000. o 'Alto': si es mayor a 90,000.
 SELECT e.emp_no, e.first_name, e.last_name, CASE WHEN s.salary < 50000 THEN 'Bajo' WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio' ELSE 'Alto' END AS categoria_salarial FROM employees e JOIN salaries s ON e.emp_no = s.emp_no WHERE s.to_date = '9999-01-01';
 
 -- 24 Mes de Contratación: Genera un reporte que cuente cuántos empleados fueron contratados en cada mes del año (independientemente del año).
 SELECT MONTH(hire_date) AS mes, COUNT(*) AS cantidad FROM employees group by month(hire_date) ORDER BY mes;
 
 -- 25 Iniciales de Empleados: Crea una columna que muestre las iniciales de cada empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.').
 SELECT CONCAT(LEFT(first_name,1), '.', LEFT(last_name,1), '.')AS iniaciales FROM employees LIMIT 100;
 
 -- Sección 5: Desafío Final
-- 26 Departamento con el Mejor Salario Promedio: ¿Qué departamento tiene el salario promedio actual más alto?
SELECT d.dept_name, AVG(s.salary) AS salario_promedio
FROM departments d
JOIN dept_emp de ON d.dept_no = de.dept_no
JOIN salaries s ON de.emp_no = s.emp_no
WHERE de.to_date = '9999-01-01' AND s.to_date = '9999-01-01'
GROUP BY d.dept_name
ORDER BY salario_promedio DESC
LIMIT 1;

-- 27 Gerente con Más Tiempo en el Cargo: Encuentra al gerente que ha estado en su puesto por más tiempo. Muestra su nombre y el número de días en el cargo.
SELECT e.first_name, e.last_name,
       DATEDIFF(dm.to_date, dm.from_date) AS dias_en_cargo
FROM dept_manager dm
JOIN employees e ON dm.emp_no = e.emp_no
ORDER BY dias_en_cargo DESC
LIMIT 1;

-- 28 Incremento Salarial por Empleado: Para el empleado 10001, calcula la diferencia entre su primer salario y su salario actual.
SELECT e.emp_no, e.first_name, e.last_name,
       (MAX(s.salary) - MIN(s.salary)) AS incremento
FROM employees e
JOIN salaries s ON e.emp_no = s.emp_no
WHERE e.emp_no = 10001;

-- 29 Empleados Contratados el Mismo Día: Encuentra todos los pares de empleados que fueron contratados en la misma fecha.
SELECT e1.emp_no, e1.first_name, e1.last_name,
       e2.emp_no, e2.first_name, e2.last_name,
       e1.hire_date
FROM employees e1
JOIN employees e2
  ON e1.hire_date = e2.hire_date
 AND e1.emp_no < e2.emp_no
ORDER BY e1.hire_date;

-- 30 El Ingeniero Mejor Pagado: ¿Quién es el 'Senior Engineer' con el salario actual más alto en toda la empresa? Muestra su nombre, apellido y salario.
SELECT e.first_name, e.last_name, s.salary
FROM employees e
JOIN titles t ON e.emp_no = t.emp_no
JOIN salaries s ON e.emp_no = s.emp_no
WHERE t.title = 'Senior Engineer'
  AND t.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01'
ORDER BY s.salary DESC
LIMIT 1;