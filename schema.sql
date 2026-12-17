SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Database: crumbandco_payroll

-- Table structure for table departments

CREATE TABLE departments (
  id int(11) NOT NULL,
  name varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table departments

INSERT INTO departments (id, name) VALUES
(4, 'Administration'),
(3, 'Delivery'),
(1, 'Production'),
(2, 'Sales');

-- Table structure for table employees
CREATE TABLE employees (
  id int(11) NOT NULL,
  emp_no varchar(20) NOT NULL,
  full_name varchar(100) NOT NULL,
  id_number varchar(20) NOT NULL,
  email varchar(100) DEFAULT NULL,
  phone varchar(20) DEFAULT NULL,
  department_id int(11) NOT NULL,
  position varchar(80) NOT NULL,
  hire_date date NOT NULL,
  basic_salary decimal(10,2) NOT NULL,
  house_allowance decimal(10,2) NOT NULL DEFAULT 0.00,
  transport_allowance decimal(10,2) NOT NULL DEFAULT 0.00,
  status enum('active','inactive') NOT NULL DEFAULT 'active',
  created_at timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table employees


INSERT INTO employees (id, emp_no, full_name, id_number, email, phone, department_id, position, hire_date, basic_salary, house_allowance, transport_allowance, status, created_at) VALUES
(1, 'CC001', 'Grace Wanjiru', '30111222', 'grace@crumbandco.example', '0712000001', 1, 'Head Baker', '2019-03-01', 65000.00, 10000.00, 3000.00, 'active', '2026-12-06 14:08:23'),
(2, 'CC002', 'Peter Mwangi', '31222333', 'peter@crumbandco.example', '0712000002', 1, 'Night Baker', '2021-06-15', 38000.00, 5000.00, 2000.00, 'active', '2026-12-06 14:08:23'),
(3, 'CC003', 'Amina Hassan', '32333444', 'amina@crumbandco.example', '0712000003', 2, 'Cashier', '2022-01-10', 28000.00, 3000.00, 2000.00, 'active', '2026-12-06 14:08:23'),
(4, 'CC004', 'Brian Kiptoo', '33444555', 'brian@crumbandco.example', '0712000004', 3, 'Delivery Rider', '2023-02-20', 25000.00, 2000.00, 3000.00, 'active', '2026-12-06 14:08:23'),
(5, 'CC005', 'Charles Maina', '34657890', 'mainacharles001@gmail.com', '0789765545', 4, 'System Admin', '2026-12-03', 85000.00, 25000.00, 12000.00, 'active', '2026-12-06 14:33:55'),
(6, 'CC006', 'Joseph Mwangi', '43789076', 'jmwangi254@gmail.com', '0799087654', 2, 'Sales Manager', '2026-11-30', 75000.00, 11500.00, 9800.00, 'active', '2026-12-06 15:48:43'),
(7, 'CC007', 'Victor Munene', '41675647', 'vmunene098@gmail.com', '0786345543', 1, 'Assistant chef', '2026-12-01', 55000.00, 4500.00, 3700.00, 'active', '2026-12-07 09:36:58');

-- Table structure for table payroll

CREATE TABLE payroll (
  id int(11) NOT NULL,
  employee_id int(11) NOT NULL,
  pay_month char(7) NOT NULL,
  basic_salary decimal(10,2) NOT NULL,
  allowances decimal(10,2) NOT NULL DEFAULT 0.00,
  overtime_hours decimal(5,2) NOT NULL DEFAULT 0.00,
  overtime_pay decimal(10,2) NOT NULL DEFAULT 0.00,
  gross_pay decimal(10,2) NOT NULL,
  nssf decimal(10,2) NOT NULL DEFAULT 0.00,
  shif decimal(10,2) NOT NULL DEFAULT 0.00,
  housing_levy decimal(10,2) NOT NULL DEFAULT 0.00,
  paye decimal(10,2) NOT NULL DEFAULT 0.00,
  other_deductions decimal(10,2) NOT NULL DEFAULT 0.00,
  total_deductions decimal(10,2) NOT NULL,
  net_pay decimal(10,2) NOT NULL,
  processed_by int(11) DEFAULT NULL,
  created_at timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table payroll

INSERT INTO payroll (id, employee_id, pay_month, basic_salary, allowances, overtime_hours, overtime_pay, gross_pay, nssf, shif, housing_levy, paye, other_deductions, total_deductions, net_pay, processed_by, created_at) VALUES
(1, 1, '2026-12', 65000.00, 13000.00, 5.00, 2769.89, 80769.89, 4846.19, 2221.17, 1211.55, 14130.64, 0.00, 22409.55, 58360.34, 2, '2026-12-06 14:45:20'),
(2, 2, '2026-12', 38000.00, 7000.00, 10.00, 3238.64, 48238.64, 2894.32, 1326.56, 723.58, 5371.60, 0.00, 10316.06, 37922.58, 2, '2026-12-06 14:45:20'),
(3, 3, '2026-12', 28000.00, 5000.00, 0.00, 0.00, 33000.00, 1980.00, 907.50, 495.00, 1404.38, 0.00, 4786.88, 28213.12, 2, '2026-12-06 14:45:20'),
(4, 4, '2026-12', 25000.00, 5000.00, 0.00, 0.00, 30000.00, 1800.00, 825.00, 450.00, 731.25, 0.00, 3806.25, 26193.75, 2, '2026-12-06 14:45:20'),
(5, 5, '2026-12', 85000.00, 37000.00, 2.00, 1448.86, 123448.86, 6480.00, 3394.84, 1851.73, 25900.04, 0.00, 37626.61, 85822.25, 2, '2026-12-06 14:45:20'),
(31, 6, '2026-12', 75000.00, 21300.00, 0.00, 0.00, 96300.00, 5778.00, 2648.25, 1444.50, 18312.13, 0.00, 28182.88, 68117.12, 2, '2026-12-06 15:51:24');

-- Table structure for table settings

CREATE TABLE settings (
  name varchar(50) NOT NULL,
  value decimal(10,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table settings

INSERT INTO settings (name, value) VALUES
('housing_rate', 0.0150),
('nssf_max', 6480.0000),
('nssf_rate', 0.0600),
('overtime_multiplier', 1.5000),
('personal_relief', 2400.0000),
('shif_min', 300.0000),
('shif_rate', 0.0275),
('standard_monthly_hours', 176.0000);

-- Table structure for table users

CREATE TABLE users (
  id int(11) NOT NULL,
  username varchar(50) NOT NULL,
  password_hash varchar(255) NOT NULL,
  full_name varchar(100) NOT NULL,
  role enum('admin','accountant') NOT NULL DEFAULT 'accountant',
  created_at timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table users

INSERT INTO users (id, username, password_hash, full_name, role, created_at) VALUES
(1, 'admin', '$2y$12$/Xv5Wnnv46P2bb7ZhDVhceh5WtTYLH8P.Z9nxw0BLIYk1I2bqM1GW', 'System Administrator', 'admin', '2026-12-06 14:13:33'),
(2, 'Supervisor', '$2y$12$em0g59OUHyzRzbkCW5M46ub1/sowhKlgw/drQuAUhyQ3LkAaT.5IS', 'Silvester Maina', 'accountant', '2026-12-06 15:40:40');

-- Indexes for table departments
ALTER TABLE departments
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY name (name);


-- Indexes for table employees
ALTER TABLE employees
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY emp_no (emp_no),
  ADD UNIQUE KEY id_number (id_number),
  ADD KEY department_id (department_id);

-- Indexes for table payroll

ALTER TABLE payroll
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY one_payslip_per_month (employee_id,pay_month),
  ADD KEY processed_by (processed_by);

-- Indexes for table settings

ALTER TABLE settings
  ADD PRIMARY KEY (name);

-- Indexes for table users

ALTER TABLE users
  ADD PRIMARY KEY (id),
  ADD UNIQUE KEY username (username);


-- AUTO_INCREMENT for dumped tables

-- AUTO_INCREMENT for table departments

ALTER TABLE departments
  MODIFY id int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

-- AUTO_INCREMENT for table employees
ALTER TABLE employees
  MODIFY id int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

-- AUTO_INCREMENT for table payroll

ALTER TABLE payroll
  MODIFY id int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

-- AUTO_INCREMENT for table users

ALTER TABLE users
  MODIFY id int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- Constraints for dumped tables

-- Constraints for table employees
ALTER TABLE employees
  ADD CONSTRAINT employees_ibfk_1 FOREIGN KEY (department_id) REFERENCES departments (id);

-- Constraints for table payroll

ALTER TABLE payroll
  ADD CONSTRAINT payroll_ibfk_1 FOREIGN KEY (employee_id) REFERENCES employees (id),
  ADD CONSTRAINT payroll_ibfk_2 FOREIGN KEY (processed_by) REFERENCES `users` (id);
COMMIT;


