create database hospital;

use hospital;

create table doctors(
	doctor_id int primary key,
    first_name varchar(30),
    last_name varchar(30),
    specialization varchar(30),
    phone_number bigint,
    years_of_experience int,
    hospital_branch varchar(30),
    email varchar(100)
);

select * from doctors;

create table patients(
	patient_id varchar(4) primary key,
    first_name text,
    last_name text,
	gender text,
    date_of_birth text,
    contact_number bigint,
    address text,
    registration_date text,
    insurance_provider text,
    insurance_number text,
    email text
);

select * from patients;

create table appointments(
	appointment_id varchar(4) primary key,
    patient_id varchar(4), constraint fk_patient foreign key (patient_id) references patients(patient_id),  
    doctor_id varchar(4), constraint fk_doctor foreign key (doctor_id) references doctors(doctor_id),
    appointment_date text,
    appointment_time text,
    reason_for_visit text,
    status text
);


Select * from appointments;

create table treatments(
	treatment_id varchar(4) primary key,
    appointment_id varchar(4), constraint fk_appointment foreign key (appointment_id) references appointments(appointment_id),
    treatment_type text,
    description text,
    cost double,
    treatment_date text
);

Select * from treatments;

create table billings(
	bill_id varchar(4) primary key,
    patient_id varchar(4), constraint fk_patient2 foreign key (patient_id) references patients(patient_id),
    treatment_id varchar(4), constraint fk_treatment foreign key (treatment_id) references treatments(treatment_id),
    bill_date text,
    amount double,
    payment_method text,
    payment_status text
);

select * from billings;

--  analysis based on patients 
 
select count(*) from patients where gender="M";
select count(*) from patients where gender="F";

-- query to check which doctor has been assigned for the appointment and to check the status of the appointment. 
 
 select doc.first_name,doc.last_name,a.patient_id,a.status 
from appointments a join doctors doc on 
doc.doctor_id=a.doctor_id;  

-- query to count the number of appointment for particular doctor

select distinct(a.reason_for_visit) 
	as reason_for_visit,doc.first_name,doc.last_name 
    from appointments a 
    join doctors doc on doc.doctor_id=a.doctor_id 
    group by a.appointment_id;  

-- query to check the sales based on the treatment

select sum(b.amount) as total_revenue,t.treatment_type
	from billings b 
    inner join treatments t on b.treatment_id=t.treatment_id 
    group by t.treatment_type
    order by total_revenue desc;


-- query to check the patients getting highest revenue for the hospital

 select sum(b.amount) as total_revenue,p.first_name as first_name,p.last_name as last_name
	from billings b 
    inner join patients p on b.patient_id=p.patient_id 
    group by first_name,last_name
    order by total_revenue desc;
    
 -- query to check the total revenue by the patients with respect to the treatment type   
    
 select sum(b.amount) as total_revenue,p.first_name as first_name,p.last_name as last_name, t.treatment_type
	from billings b 
    inner join patients p on b.patient_id=p.patient_id 
    join treatments t on b.treatment_id=t.treatment_id
    group by first_name,last_name,t.treatment_type
    order by total_revenue desc;   

-- query to check the number of patients with respective doctors
 
 select count(p.patient_id) as total_patients, d.first_name,d.last_name
	from appointments a join patients p 
	on a.patient_id=p.patient_id
    join doctors d on d.doctor_id=a.doctor_id
    group by d.first_name,d.last_name
    order by total_patients desc;

-- query to see the total number of patient visited for the emergency reason and the doctors which handled them 

select count(p.patient_id) as total_patients, d.first_name,d.last_name,a.reason_for_visit
	from appointments a join patients p 
	on a.patient_id=p.patient_id
    join doctors d on d.doctor_id=a.doctor_id
    where a.reason_for_visit='Emergency'
    group by d.first_name,d.last_name
    order by total_patients desc; 
    


select b.patient_id,b.amount from billings b where b.amount>
(select avg(amount) from billings  where patient_id=b.patient_id);


select distinct doctor_id,
	status ,
	count(appointment_id) over (partition by status) as total_appointment 
    from appointments;

select * from appointments  
	where status="cancelled" and reason_for_visit="checkup" 
    and
    ((select appointment_date where appointment_date 
    between '2/1/2023' and '6/1/2023' ));
    
    