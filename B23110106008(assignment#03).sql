CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT NULL,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    budget DECIMAL(12,2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE employee_projects (
    emp_id INT,
    project_id INT,
    hours_worked INT,
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);

INSERT INTO departments VALUES
(1, 'HR', 'Karachi'),
(2, 'IT', 'Lahore'),
(3, 'Finance', 'Islamabad'),
(4, 'Marketing', 'Karachi');

INSERT INTO employees VALUES
(101, 'Ali', 50000, 1, '2021-01-01'),
(102, 'Sara', 60000, 2, '2022-03-15'),
(103, 'Bilal', 55000, 2, '2020-06-10'),
(104, 'Ayesha', 70000, NULL, '2021-08-25'),
(105, 'Omar', 45000, 3, '2019-11-05');

INSERT INTO projects VALUES
(201, 'ERP System', 1000000, '2022-01-01', '2022-12-31'),
(202, 'Website Redesign', 300000, '2023-01-01', '2023-06-30'),
(203, 'Marketing Campaign', 200000, '2023-03-01', '2023-09-01');

INSERT INTO employee_projects VALUES
(101, 201, 120),
(102, 201, 100),
(103, 202, 80),
(105, 201, 50);

SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

SELECT d.dept_id, d.dept_name, e.emp_name
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id;

SELECT emp_id, emp_name
FROM employees
WHERE dept_id IS NULL;

SELECT p.project_id, p.project_name, e.emp_name
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN employees e ON ep.emp_id = e.emp_id;

SELECT d.dept_id, d.dept_name, COALESCE(SUM(ep.hours_worked),0) AS total_hours
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
LEFT JOIN employee_projects ep ON e.emp_id = ep.emp_id
GROUP BY d.dept_id, d.dept_name;

SELECT e.emp_id, e.emp_name
FROM employees e
LEFT JOIN employee_projects ep ON e.emp_id = ep.emp_id
WHERE ep.project_id IS NULL;
