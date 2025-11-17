CREATE TABLE team (
    id serial primary key,
    "name" varchar(50)
);

CREATE TABLE employee (
    id serial primary key,
    first_name varchar(100),
    last_name varchar(100),
    contract_type varchar(50),
    salary int,
    team_id int,
    foreign key (team_id) references team(id)
);

CREATE TABLE leave (
    id serial primary key,
    start_date date,
    end_date date,
    employee_id int,
    foreign key (employee_id) references employee(id)
);


INSERT INTO team(name) VALUES
('Développement'),
('Marketing'),
('RH');

INSERT INTO employee(first_name, last_name, team_id, contract_type, salary) VALUES
('Jean', 'Rakoto', 1, 'CDI', 150000),
('Sarah', 'Randria', 2, 'CDD', 200000),
('Paul', 'Rakotobe', NULL, 'CDI', 175000),
('Mina', 'Andry', 1, 'Stage', 90000),
('Lova', 'Rasolo', NULL, 'Stage', 80000);

INSERT INTO leave(start_date, end_date, employee_id) VALUES
('2025-11-15', '2025-11-20', 1),
('2025-11-17', '2025-11-17', 2),
('2025-11-10', '2025-11-26', 4);

SELECT id, first_name, last_name
FROM employee
WHERE team_id IS NULL;

SELECT e.id, e.first_name, e.last_name
FROM employee e
LEFT JOIN leave l ON e.id = l.employee_id
WHERE l.employee_id IS NULL;

SELECT 
    l.id AS congé_id,
    l.start_date,
    l.end_date,
    e.first_name,
    e.last_name,
    COALESCE(t.name, 'Sans équipe') AS équipe
FROM leave l
JOIN employee e ON l.employee_id = e.id
LEFT JOIN team t ON e.team_id = t.id
ORDER BY l.start_date DESC;

SELECT 
    contract_type,
    COUNT(*) AS nombre_employés
FROM employee
GROUP BY contract_type
ORDER BY nombre_employés DESC;

SELECT COUNT(DISTINCT employee_id) AS employés_en_congé_aujourdhui
FROM leave
WHERE CURRENT_DATE BETWEEN start_date AND end_date;

SELECT 
    e.id,
    e.first_name,
    e.last_name,
    COALESCE(t.name, 'Sans équipe') AS équipe
FROM employee e
JOIN leave l ON e.id = l.employee_id
LEFT JOIN team t ON e.team_id = t.id
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date
ORDER BY e.last_name, e.first_name;