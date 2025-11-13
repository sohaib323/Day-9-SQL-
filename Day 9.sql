### Day 9 (12/11): Date Functions

**Topics:** DATE functions, date arithmetic, EXTRACT


### Practice Questions:

1. Extract the year from all patient arrival dates.
2. Calculate the length of stay for each patient (departure_date - arrival_date).
3. Find all patients who arrived in a specific month.


select extract(year from arrival_date)as arrival_date_year from patients;

SELECT 
    patient_id,
    name,
    arrival_date,
    departure_date,
    (departure_date - arrival_date) AS length_of_stay
FROM patients;


select * from patients where extract(month from arrival_date)=3;


### Daily Challenge:

**Question:** Calculate the average length of stay (in days) for each service, 
showing only services where the average stay is more than 7 days. Also show the count of patients and order by 
average stay descending.


select service,avg(departure_date-arrival_date) as stay,count(patient_id) from patients group by service
having avg(departure_date-arrival_date) > 7 order by stay desc;











