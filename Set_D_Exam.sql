-- SQL EXAMINATION PRACTICE – SET D
-- Extracted from the original five-set script.
-- Database: clinic
-- MySQL 8.0+

/************************************************************
                    SET 4 – CLINIC VISITS
************************************************************/
CREATE DATABASE IF NOT EXISTS clinic;
USE clinic;

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(60),
    specialization VARCHAR(50),
    city VARCHAR(40)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    doctor_id INT,
    patient_name VARCHAR(60),
    appointment_date DATE,
    fee DECIMAL(10,2),
    visit_status VARCHAR(20)
);

INSERT INTO doctors VALUES
(21, 'Dr Arun', 'General Medicine', 'Kochi'),
(22, 'Dr Maya', 'Dermatology', 'Calicut'),
(23, 'Dr Nikhil', 'Cardiology', 'Bangalore'),
(24, 'Dr Sana', 'Paediatrics', 'Chennai'),
(25, 'Dr Vivek', 'Orthopaedics', 'Mumbai'),
(26, 'Dr Diya', 'ENT', 'Delhi');

INSERT INTO appointments VALUES
(401, 21, 'Akhil', '2026-07-01', 500, 'Completed'),
(402, 22, 'Nisha', '2026-07-02', 700, 'Completed'),
(403, 23, 'Rohan', '2026-07-03', 1200, 'Pending'),
(404, 21, 'Meera', '2026-07-05', 500, 'Completed'),
(405, 24, 'Fathima', '2026-07-06', 600, 'Cancelled'),
(406, 25, 'Kiran', '2026-07-08', 900, 'Completed'),
(407, 22, 'Anu', '2026-07-09', 700, 'Pending'),
(408, 23, 'Rahul', '2026-07-10', 1200, 'Completed'),
(409, NULL, 'Irfan', '2026-07-11', 400, 'Pending'),
(410, 25, 'Tara', '2026-07-12', 900, 'Completed');

-- Q1. Display all information about the doctors.
select * from doctors;
-- Q2. Add a column named email that can store up to 100 characters to the doctors table.
alter table doctors add column email varchar(100);
-- Q3. Change the doctor_name column so it can store up to 100 characters.
desc doctors;
alter table doctors modify doctor_name varchar(100);
-- Q4. Change the fee for appointment 405 to 650.
select *from appointments;
update appointments set fee=650 where appointment_id=405;
-- Q5. Display appointment IDs and patient names for visits with a fee above 500 and a status of Completed or Pending.
select appointment_id,patient_name from appointments where fee>500 and (visit_status='completed' or visit_status='pending');
-- Q6. Find the total, average, highest and lowest appointment fee, along with the number of appointments.
select sum(fee)as total_fee,avg(fee)as avg_fee,max(fee)as highest_fee,min(fee)as lowest_fee,count(*)as no_of_appointments from appointments;
-- Q7. Display the total fees collected for each visit status.
select visit_status,sum(fee)as total_fee from appointments group by visit_status;
-- Q8. Display the number of appointments for each visit status, from the highest count to the lowest.
select visit_status,count(*)as no_of_appointments from appointments group by visit_status order by  no_of_appointments desc;
-- Q9. Display appointments with a fee above 600, arranged from the highest fee to the lowest.
select appointment_id,fee from appointments where fee>600 order by fee desc;
-- Q10. Display the first five appointments when arranged from the newest date to the oldest.
select appointment_id,appointment_date from appointments  order by appointment_date desc limit 5 ;
-- Q11. Display appointments that do not have a doctor assigned.
select  appointment_id from appointments where doctor_id is null;
-- Q12. Display appointment IDs and show 'Doctor Not Assigned' wherever the doctor ID is missing.
select appointment_id,ifnull(doctor_id,'Doctor Not Assigned')doctor_id from appointments;
-- Q13. Display patient names in uppercase and show the number of characters in each name.
select upper(patient_name)as upper,length(patient_name)as length from appointments;
-- Q14. Display appointment IDs and fees with 'Expensive' for fees of 900 or more and 'Regular' otherwise.
 select appointment_id,fee ,if(fee>=900,'Expensive','Regular')as fee_status from appointments;
-- Q15. Classify appointment fees as 'High' for 1000 or more, 'Medium' from 600 to 999, and 'Low' below 600.
select fee,
case
when fee>=1000 then 'High'
when fee>=600 then 'medium'
else
'low'
end as fee_level from appointments;
-- Q16. Create a named temporary result containing completed appointments and display the appointment ID, patient name and fee.
with info as(select appointment_id,patient_name,fee from appointments where visit_status='completed') select *from info;
-- Q17. Display each appointment with the name of the doctor responsible. Show only records that have a matching doctor.
select appointments.appointment_id,doctors.doctor_name from appointments inner join doctors on appointments.doctor_id=doctors.doctor_id;
-- Q18. Display every doctor and their appointments, including doctors with no appointments.
select appointments.appointment_id,doctors.doctor_name from appointments right join doctors on appointments.doctor_id=doctors.doctor_id;
-- Q19. Display every appointment and the matching doctor details, including appointments without an assigned doctor.
select appointments.appointment_id,doctors.doctor_name from appointments left join doctors on appointments.doctor_id=doctors.doctor_id;
-- Q20. Display all doctors and all appointments in one result, including unmatched records from both tables.
select appointments.appointment_id,doctors.doctor_name from appointments left join doctors on appointments.doctor_id=doctors.doctor_id union select appointments.appointment_id,doctors.doctor_name from appointments right join doctors on appointments.doctor_id=doctors.doctor_id;
