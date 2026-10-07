CREATE SCHEMA IF NOT EXISTS _02_filtering;

DROP TABLE IF EXISTS _02_filtering.employees;

CREATE TABLE _02_filtering.employees
(
    employee_id           INT PRIMARY KEY,
    first_name            VARCHAR(50),
    last_name             VARCHAR(50),
    gender                VARCHAR(10),
    department            VARCHAR(30),
    city                  VARCHAR(30),
    email                 VARCHAR(100),
    phone                 VARCHAR(15),
    salary                NUMERIC(10,2),
    bonus                 NUMERIC(10,2),
    hire_date             DATE,
    performance_rating    INT
);


INSERT INTO _02_filtering.employees VALUES
(1,'John','Smith','Male','IT','Hyderabad','john.smith@gmail.com','9876543210',60000,5000,'2022-01-15',4),

(2,'Emma','Johnson','Female','HR','Bengaluru',NULL,'9876543211',55000,NULL,'2021-03-10',5),

(3,'Michael','Brown','Male','Finance','Chennai','michael@yahoo.com','9876543212',70000,8000,'2020-07-22',5),

(4,'Sophia','Williams','Female','IT','Hyderabad',NULL,'9876543213',65000,6000,'2023-02-01',4),

(5,'James','Davis','Male','Marketing','Mumbai','james@gmail.com','9876543214',50000,NULL,'2022-09-12',3),

(6,'john','Miller','Male','IT','Pune','john.miller@gmail.com','9876543215',62000,4000,'2023-05-18',4),

(7,'Jennifer','Wilson','Female','HR','Delhi','jennifer@company.com','9876543216',58000,3000,'2021-11-20',5),

(8,'Jack','Moore','Male','Sales','Hyderabad','jack@gmail.com','9876543217',48000,NULL,'2020-12-15',2),

(9,'Jacob','Taylor','Male','Finance','Delhi','jacob@yahoo.com','9876543218',72000,9000,'2022-08-09',5),

(10,'Julia','Anderson','Female','IT','Bengaluru','julia@gmail.com','9876543219',61000,NULL,'2024-01-05',4),

(11,'Brian','Thomas','Male','Marketing','Mumbai',NULL,'9876543220',53000,1500,'2019-04-18',3),

(12,'Kiran','Jackson','Male','Sales','Chennai','kiran@gmail.com','9876543221',51000,NULL,'2023-06-21',3),

(13,'Samuel','White','Male','Finance','Hyderabad','samuel@yahoo.com','9876543222',76000,10000,'2021-09-30',5),

(14,'Sarah','Harris','Female','HR','Pune','sarah@gmail.com','9876543223',59000,2500,'2022-05-14',4),

(15,'David','Martin','Male','IT','Delhi','david@gmail.com','9876543224',67000,5500,'2020-10-10',5),

(16,'Emily','Thompson','Female','Marketing','Hyderabad','emily@yahoo.com','9876543225',52000,NULL,'2024-02-17',2),

(17,'Joseph','Garcia','Male','Finance','Bengaluru','joseph@gmail.com','9876543226',69000,6500,'2022-12-12',4),

(18,'James','Martinez','Male','Sales','Mumbai',NULL,'9876543227',54000,NULL,'2021-08-08',3),

(19,'Sophie','Robinson','Female','HR','Chennai','sophie@gmail.com','9876543228',56000,1800,'2023-03-11',4),

(20,'Jonathan','Clark','Male','IT','Hyderabad','jonathan@gmail.com','9876543229',73000,7500,'2024-04-01',5);