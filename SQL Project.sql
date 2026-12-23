use hotel_management;
CREATE TABLE Properties (
    property_id int PRIMARY KEY,
    property_name VARCHAR(50),
    city VARCHAR(30),
    region VARCHAR(40),
    total_rooms INT,
    star_rating int,
    opening_date DATE
);
CREATE TABLE employees (
    employee_id int PRIMARY KEY,
    property_id int,
    full_name VARCHAR(150),
    role_title VARCHAR(100),
    department VARCHAR(100),
    access_level VARCHAR(50),
    hire_date DATE,
    status VARCHAR(30),

    CONSTRAINT fk_employee_property
    FOREIGN KEY (property_id)
    REFERENCES properties(property_id)
);
select*from proprties;
CREATE TABLE guests(
    guest_id int PRIMARY KEY,
    full_name VARCHAR(150),
    email VARCHAR(150) unique,
    nationality VARCHAR(100),
    loyalty_tier VARCHAR(50),
    registered_date DATE
);
CREATE TABLE role_permissions (
    role_title VARCHAR(100),
    data_domain VARCHAR(100),
    access_scope VARCHAR(100),
    permission_type VARCHAR(50),
    PRIMARY KEY (role_title, data_domain)
);
select*from role_permissions ;
select*from properties;
alter table properties modify property_id varchar(10);
update properties set property_id=001 where opening_date="2012-06-15";
set sql_safe_updates=0;
select count(property_id)from propertiesss;
select*from guests;
select distinct property_id from properties;
show create table employees;
ALTER TABLE employees
DROP FOREIGN KEY employee_property;
SELECT CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_NAME = 'employees'
AND COLUMN_NAME = 'property_id'
AND REFERENCED_TABLE_NAME = 'properties';
ALTER TABLE employees
DROP FOREIGN KEY fk_employee_property;
ALTER TABLE properties
MODIFY property_id VARCHAR(10);
ALTER TABLE employees
MODIFY property_id VARCHAR(10);
select property_id from properties;
UPDATE properties
SET property_id = CASE property_id
    WHEN '1' THEN '01'
    WHEN '2756' THEN '02'
    WHEN '2757' THEN '03'
    WHEN '2758' THEN '04'
    WHEN '2759' THEN '05'
    WHEN 'null' THEN '06'
END;
select ifnull(property_id,06)from properties;
ALTER TABLE employees
MODIFY property_id VARCHAR(10);
ALTER TABLE employees
ADD CONSTRAINT fk_employee_property
FOREIGN KEY (property_id)
REFERENCES properties(property_id);
select*from employees;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM guests;
SELECT COUNT(*) FROM properties;
SELECT COUNT(*) FROM role_permissions;
show create table properties;
SELECT *
FROM properties
WHERE city LIKE '%@%';
UPDATE properties
SET city = 'lombok'
WHERE property_id = '05';
SELECT *
FROM employees
WHERE full_name LIKE '%@%';
UPDATE employees
SET full_name = 'kezia riyanti'
WHERE employee_id = 7201;
update employees set access_level="Staff" where employee_id=25;

         #SHOW TABLES
select*from employees;
select*from properties;
select*from guests;
select*from role_permissions;

                         #DATA CLEANING
                       --#NULL VALUES CHECKING

SELECT *
FROM employees
WHERE employee_id IS NULL
OR full_name IS NULL
OR department IS NULL
OR hire_date IS NULL;
SELECT *
FROM guests
WHERE guest_id IS NULL
OR full_name IS NULL
OR email IS NULL
OR nationality IS NULL
OR loyalty_tier IS NULL;
SELECT *
FROM properties
WHERE property_id IS NULL
OR property_name IS NULL
OR city IS NULL
OR total_rooms IS NULL
OR star_rating IS NULL;
SELECT *
FROM role_permissions
WHERE role_title IS NULL
OR data_domain IS NULL
OR access_scope IS NULL
OR permission_type IS NULL;
#NULL Value Checking:i Checked all four tables for NULL values in important columns. No NULL records were found.


                  --#REMOVE EXTRA SPACES USING TRIM
UPDATE employees
SET full_name = TRIM(full_name),
department = TRIM(department),
role_title = TRIM(role_title),
access_level = TRIM(access_level),
status = TRIM(status);
UPDATE guests
SET full_name = TRIM(full_name),
    email = TRIM(email),
    nationality = TRIM(nationality),
    loyalty_tier = TRIM(loyalty_tier);
UPDATE properties
SET property_name = TRIM(property_name),
    city = TRIM(city),
    region = TRIM(region);
UPDATE role_permissions
SET role_title = TRIM(role_title),
    data_domain = TRIM(data_domain),
    access_scope = TRIM(access_scope),
    permission_type = TRIM(permission_type);
#TRIM Function: Used the TRIM() function to remove unwanted leading and trailing spaces from text columns.
#Finally, I verified the data to make sure it was clean and ready for analysis.
#data cleaning completed.

select count(*)from employees;
#i counted the total number of records in the employees table
select count(*)from properties;
#i counted the total number of records in the properties table
select count(*)from guests;
#i counted the total number of records in the guests table
select count(*)from role_permissions;
#i counted the total number of records in the role_permissions table

    
             --#Business Qstns
select department,count(*)as total_employees from employees group by department;
#i calculate Department-wise Employee Count
#Explanation: Used COUNT() and GROUP BY to calculate the number of employees in each department.
    #insight:The Housekeeping department has the highest number of employees among the departments shown. 
    #Recommendation:This helps management understand how the workforce is distributed across different departments.
    
select*from employees where status="active";
#i identified all Active Employees
#Explanation:i Used the WHERE clause to retrieve employees whose status is Active.

SELECT property_name, city from properties order by city;
#Properties Sorted by City
#Explanation:i Used ORDER BY to arrange property details alphabetically by city.

SELECT COUNT(*) AS total_guests from guests;
#i calculate Total Number of Guests
#Explanation:i Used COUNT() to find the total number of guest records.

SELECT loyalty_tier, COUNT(*) AS total_guests from guests group by loyalty_tier;
#I analyzed guests based on their loyalty tiers.
#Explanation:i Used COUNT() and GROUP BY to find the number of guests in each loyalty tier.
    #insight:The majority of guests (1,633) do not belong to any loyalty tier, while Silver has the highest guest count among the registered loyalty tiers, with 625 guests.
    #Recommendation:the hotel has an opportunity to increase loyalty program membership by introducing attractive benefits.

SELECT p.property_name, COUNT(e.employee_id) AS total_employees FROM properties p inner JOIN employees e ON p.property_id = e.property_id GROUP BY p.property_name;
# Employee Count by Propertys
#Explanation:I connected employees and properties using INNER JOIN to find employees in each property
   #insight:Nirwana Heritage Yogyakarta has the highest employee count among the properties shown. 
   #Recommendation:This information helps management understand workforce distribution across different hotel properties.

SELECT department, COUNT(*) AS total_employees FROM employees GROUP BY department ORDER BY total_employees DESc;
#Department-wise Employee Count in Descending Order
#Explanation:i Used GROUP BY and ORDER BY to arrange departments based on employee count from highest to lowest.

SELECT e.full_name, e.status, p.property_name FROM employees e JOIN properties p ON e.property_id = p.property_id WHERE e.status = 'Active';
#I identified active employees along with their property details.
#Explanation: Used INNER JOIN and WHERE to display active employees along with their property names.

SELECT e.full_name, e.role_title, r.data_domain, r.permission_type FROM employees e JOIN role_permissions r ON e.role_title = r.role_title;
#I used INNER JOIN to connect employee roles with their permissions.
#Explanation:i Used INNER JOIN to connect employees and role_permissions through the role_title column.

SELECT property_name, total_rooms, star_rating FROM properties ORDER BY star_rating DESC;
#I analyzed Properties with Room Count and Star Rating
#Explanation:I Used ORDER BY to display properties based on their star ratings in descending order.

SELECT role_title, COUNT(*) AS total_permissions FROM role_permissions GROUP BY role_title;
#I calculated the number of permissions available for each role.
#Explanation:I Used COUNT() and GROUP BY to calculate the total number of permissions assigned to each role.
   #insight:The CEO role has the highest number of permissions among the roles shown. 
   #Recommendation:This highlights the importance of managing employee access based on their responsibilities.


WITH large_properties AS (
    SELECT property_name, total_rooms
    FROM properties
    WHERE total_rooms > 100)
SELECT *FROM large_properties;
#I used a CTE to identify properties with more than 100 rooms
#Explanation: Used a Common Table Expression (CTE) with WITH to retrieve properties having more than 100 rooms.

SELECT property_name, total_rooms FROM properties WHERE total_rooms = (SELECT MAX(total_rooms)FROM properties);
#I Identifid Property with the Highest Number of Rooms
#Explanation:I Used the MAX() function inside a subquery to identify the property with the highest room count.
   #insight:Belinda Dongoran has the highest room capacity with 200 rooms. 
   #Recommendation:This information can help management plan staffing and room maintenance efficiently

SELECT full_name, department, hire_date,RANK() OVER (PARTITION BY department ORDER BY hire_date) AS employee_rank FROM employees;
# Employee Ranking by Hire Date within Each Department
#Explanation:I Used the RANK() window function with PARTITION BY to rank employees based on their hire dates within each department.

SELECT nationality,COUNT(*) AS total_guests,DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS nationality_rank FROM guests GROUP BY nationality;
#Nationality Ranking by Guest Count
#Explanation:I Used COUNT(), GROUP BY, and DENSE_RANK() to rank nationalities based on the number of guests.


         #BUSINESS RECOMMENDATIONS

#Improve Workforce Planning: Management should review employee distribution across departments and properties to ensure proper staffing.

#Strengthen Guest Loyalty Programs: The hotel can improve guest engagement by introducing suitable offers and benefits for different loyalty tiers.

#Improve Access Management: Employee permissions should be reviewed regularly to ensure that staff members have access only to the information required for their roles.


SELECT e.full_name, e.status, p.property_name FROM employees e INNER JOIN properties p ON e.property_id = p.property_id;
