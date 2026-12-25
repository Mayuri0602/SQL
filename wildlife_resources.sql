CREATE DATABASE IF NOT EXISTS wildlife_rescue;
USE wildlife_rescue;

DROP TABLE IF EXISTS Rescue_Operations;
DROP TABLE IF EXISTS Animals;

CREATE TABLE Animals (
    animal_id INT PRIMARY KEY,
    animal_name VARCHAR(60) NOT NULL,
    species VARCHAR(50) NOT NULL,
    habitat VARCHAR(50),
    conservation_status VARCHAR(30),
    estimated_age INT,
    gender VARCHAR(10)
);

CREATE TABLE Rescue_Operations (
    rescue_id INT PRIMARY KEY,
    animal_id INT NOT NULL,
    rescue_date DATE NOT NULL,
    rescue_location VARCHAR(80),
    rescue_team VARCHAR(50),
    rescue_reason VARCHAR(50),
    treatment_cost DECIMAL(10,2),
    rescue_status VARCHAR(30),
    release_date DATE NULL,
    FOREIGN KEY (animal_id) REFERENCES Animals(animal_id)
);

INSERT INTO Animals VALUES
(1,'Moti','Leopard','Forest','Vulnerable',5,'Female'),
(2,'Sheru','Sloth Bear','Forest','Vulnerable',8,'Male'),
(3,'Chiku','Indian Pangolin','Grassland','Endangered',3,'Male'),
(4,'Gauri','Elephant','Forest','Endangered',22,'Female'),
(5,'Badal','Blackbuck','Grassland','Least Concern',4,'Male'),
(6,'Noor','Indian Star Tortoise','Scrubland','Vulnerable',6,'Female'),
(7,'Raja','Striped Hyena','Desert','Near Threatened',7,'Male'),
(8,'Mehak','Flamingo','Wetland','Least Concern',2,'Female'),
(9,'Kalu','Mugger Crocodile','Wetland','Vulnerable',11,'Male'),
(10,'Tara','Indian Wolf','Grassland','Endangered',4,'Female'),
(11,'Bijli','Peacock','Forest','Least Concern',3,'Female'),
(12,'Veer','Jackal','Desert','Least Concern',6,'Male'),
(13,'Pihu','Fishing Cat','Wetland','Vulnerable',5,'Female'),
(14,'Golu','Indian Fox','Desert','Least Concern',2,'Male'),
(15,'Dhaara','Gharial','River','Critically Endangered',13,'Female'),
(16,'Badri','Nilgai','Grassland','Least Concern',9,'Male');

INSERT INTO Rescue_Operations VALUES
(501,1,'2025-01-12','Sariska','Team Alpha','Injury',18500,'Released','2025-01-28'),
(502,2,'2025-01-19','Ranthambore','Team Beta','Human Conflict',32000,'Under Treatment',NULL),
(503,3,'2025-02-03','Kota Rural','Team Alpha','Illegal Trade',12500,'Released','2025-02-15'),
(504,4,'2025-02-14','Dholpur','Team Gamma','Habitat Loss',85000,'Under Treatment',NULL),
(505,5,'2025-02-22','Jodhpur','Team Beta','Injury',9500,'Released','2025-03-02'),
(506,6,'2025-03-05','Ajmer','Team Delta','Illegal Trade',14500,'Released','2025-03-19'),
(507,7,'2025-03-17','Jaisalmer','Team Alpha','Road Accident',22000,'Under Treatment',NULL),
(508,8,'2025-03-28','Sambhar Lake','Team Gamma','Exhaustion',7000,'Released','2025-03-31'),
(509,9,'2025-04-06','Kota','Team Delta','Human Conflict',28000,'Released','2025-04-25'),
(510,10,'2025-04-18','Barmer','Team Beta','Injury',19500,'Under Treatment',NULL),
(511,11,'2025-05-02','Udaipur','Team Alpha','Electrical Accident',6000,'Released','2025-05-08'),
(512,12,'2025-05-16','Bikaner','Team Gamma','Road Accident',11000,'Released','2025-05-27'),
(513,13,'2025-06-04','Bharatpur','Team Delta','Human Conflict',24000,'Under Treatment',NULL),
(514,14,'2025-06-21','Jaisalmer','Team Beta','Injury',8000,'Released','2025-06-29'),
(515,15,'2025-07-09','Chambal River','Team Alpha','Illegal Fishing',56000,'Under Treatment',NULL),
(516,16,'2025-07-23','Alwar','Team Gamma','Road Accident',16500,'Released','2025-08-05'),
(517,1,'2025-08-11','Sariska','Team Delta','Human Conflict',21000,'Released','2025-08-24'),
(518,5,'2025-08-29','Jaipur Outskirts','Team Beta','Injury',10500,'Released','2025-09-06'),
(519,8,'2025-09-13','Sambhar Lake','Team Alpha','Exhaustion',8500,'Under Treatment',NULL),
(520,3,'2025-10-02','Kota Rural','Team Gamma','Illegal Trade',15500,'Released','2025-10-18'),
(521,10,'2025-10-20','Barmer','Team Delta','Road Accident',23000,'Released','2025-11-04'),
(522,7,'2025-11-07','Jaisalmer','Team Alpha','Human Conflict',26500,'Released','2025-11-23'),
(523,13,'2025-11-19','Bharatpur','Team Beta','Injury',18000,'Under Treatment',NULL),
(524,15,'2025-12-03','Chambal River','Team Gamma','Illegal Fishing',62000,'Released','2025-12-29');


select * from animals;

select * from rescue_operations;


-- 1. Display all animals whose conservation status is 'Endangered'.
select animal_id, animal_name 
from animals
where conservation_status = 'Endangered';


-- 2. Find animals whose estimated age is greater than 5 years.
select animal_id, animal_name 
from animals 
where estimated_age > 5;


-- 3. Display all rescue operations carried out by Team Alpha.
select * 
from rescue_operations 
where rescue_team = 'Team Alpha';


-- 4. Find rescue operations where treatment cost is above ₹20,000.
select rescue_id, animal_id, rescue_location, rescue_team, treatment_cost 
from rescue_operations
where treatment_cost > 20000;


-- 5. Display animal names with their rescue dates.
select a.animal_name, r.rescue_date 
from animals as a
join rescue_operations as r
on a.animal_id = r.animal_id;


-- 6. Show animal name, species, rescue location and rescue status.
select a.animal_name, a.species, r.rescue_location, r.rescue_status
from animals as a
join rescue_operations as r
on a.animal_id = r.animal_id;


-- 7. Find animals that have never been rescued.
select a.*
from animals as a
left join rescue_operations as r
on a.animal_id = r.animal_id
where r.animal_id is null;


-- 8. Find animals that have been rescued more than once.
select  a.animal_id, a.animal_name, count(rescue_id) 
from animals as a
join rescue_operations as r
on a.animal_id = r.animal_id
group by a.animal_id, a.animal_name
having count(rescue_id) > 1;


-- 9. Count the total number of rescue operations.
select count(*) 
from rescue_operations ;


-- 10. Count rescue operations handled by each rescue team.
select count(rescue_id), rescue_team
from rescue_operations
group by rescue_team;

-- 11. Calculate total treatment cost for each rescue team.
select rescue_team, sum(treatment_cost) as total
from rescue_operations 
group by rescue_team;

-- 12. Find the average treatment cost for each rescue reason.
select rescue_reason, avg(treatment_cost) as average
from rescue_operations
group by rescue_reason;

-- 13. Find the most expensive rescue operation.
select * 
from rescue_operations
where treatment_cost = (select max(treatment_cost) 
                        from rescue_operations);


-- 14. Display the number of rescues for each species.
select a.species, count(r.rescue_id) as number_of_rescues
from rescue_operations as r
join animals as a
on r.animal_id = a.animal_id
group by a.species;


-- 15. Find species with more than one rescue operation.
select a.species, count(r.rescue_id) as number_of_rescues
from rescue_operations as r
join animals as a
on r.animal_id = a.animal_id
group by a.species
having number_of_rescues > 1;


-- 16. Find the total treatment cost for each animal.
select animal_id, sum(treatment_cost) 
from rescue_operations 
group by animal_id;
 


-- 17. Find animals whose total treatment cost is greater than ₹30,000.
select a.animal_id, a.animal_name, sum(r.treatment_cost) as total_cost
from animals as a 
join rescue_operations as r
on a.animal_id = r.animal_id
group by a.animal_id, a.animal_name
having sum(r.treatment_cost) > 30000;


-- 18. Display all animals rescued during the first half of 2025.
select distinct a.*
from animals a
join rescue_operations r
on a.animal_id = r.animal_id
where r.rescue_date >= '2025-01-01'
and r.rescue_date < '2025-07-01';

-- 19. Find rescue operations where release_date is NULL.
select * 
from rescue_operations
where release_date is null;


-- 20. Calculate the number of animals released and still under treatment.
select rescue_status, count(distinct animal_id)
from rescue_operations
group by rescue_status; 


-- 21. Find the animal with the highest number of rescue operations.
select a.animal_id, a.animal_name, count(r.rescue_id) as total_rescues
from animals as a
join rescue_operations as r 
on a.animal_id = r.animal_id
group by a.animal_id, a.animal_name
order by total_rescues desc
limit 1;



WITH Animal_Rescues AS (
    SELECT a.animal_id, a.animal_name,
           COUNT(r.rescue_id) AS total_rescues
    FROM animals a
    JOIN rescue_operations r
    ON a.animal_id = r.animal_id
    GROUP BY a.animal_id, a.animal_name
),
Ranked_Animals AS (
    SELECT *,
           DENSE_RANK() OVER (
               ORDER BY total_rescues DESC
           ) AS rnk
    FROM Animal_Rescues
)
SELECT *
FROM Ranked_Animals
WHERE rnk = 1;



-- 22. Find the second-highest treatment cost.
SELECT MAX(treatment_cost) AS second_highest_cost
FROM rescue_operations
WHERE treatment_cost < (
    SELECT MAX(treatment_cost)
    FROM rescue_operations
);


-- 23. Find the rescue team with the highest total treatment cost.
SELECT rescue_team, SUM(treatment_cost) AS total_cost
FROM rescue_operations
GROUP BY rescue_team
ORDER BY total_cost DESC
LIMIT 1;


-- 24. Display each animal's latest rescue date.
SELECT a.animal_id, a.animal_name,
       MAX(r.rescue_date) AS latest_rescue_date
FROM animals a
JOIN rescue_operations r
ON a.animal_id = r.animal_id
GROUP BY a.animal_id, a.animal_name;


-- 25. Find the average number of days between rescue and release for released animals.
SELECT AVG(DATEDIFF(release_date, rescue_date))
       AS average_days
FROM rescue_operations
WHERE rescue_status = 'Released'
AND release_date IS NOT NULL;


-- 26. Rank rescue operations by treatment cost from highest to lowest.
SELECT rescue_id, animal_id, treatment_cost,
       RANK() OVER (
           ORDER BY treatment_cost DESC
       ) AS cost_rank
FROM rescue_operations;


-- 27. Rank animals by their total treatment cost.
SELECT a.animal_id, a.animal_name,
       SUM(r.treatment_cost) AS total_cost,
       DENSE_RANK() OVER (
           ORDER BY SUM(r.treatment_cost) DESC
       ) AS cost_rank
FROM animals a
JOIN rescue_operations r
ON a.animal_id = r.animal_id
GROUP BY a.animal_id, a.animal_name;


-- 28. Display a running total of treatment costs ordered by rescue date.
SELECT rescue_id, rescue_date, treatment_cost,
       SUM(treatment_cost) OVER (
           ORDER BY rescue_date, rescue_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS running_total
FROM rescue_operations;


-- 29. Find the most recent rescue operation for every animal using ROW_NUMBER().
WITH Latest_Rescue AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY animal_id
               ORDER BY rescue_date DESC, rescue_id DESC
           ) AS rn
    FROM rescue_operations
)
SELECT *
FROM Latest_Rescue
WHERE rn = 1;


-- 30. Use a CTE to find teams whose total treatment cost is above the overall average team cost.
with Team_Cost as (
    select rescue_team,
           SUM(treatment_cost) AS total_cost
    FROM rescue_operations
    GROUP BY rescue_team
)
SELECT rescue_team, total_cost
FROM Team_Cost
WHERE total_cost > (select avg(total_cost)
                    FROM Team_Cost);
