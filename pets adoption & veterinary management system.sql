#pets adoption & veterinary database management project

create database pet_adoption;
use pet_adoption;

#breeds in the pet adoption center
 
create table breeds(
breed_id int primary key not null auto_increment,
breed_name varchar(30),
breed_type varchar(20)
 );

#Table for pets detail 

create table pets(
pet_id int primary key not null auto_increment,
pet_name varchar(100),
breed_id int,
age int, 
gender varchar(10),
health_status varchar(50),
adoption_status varchar(50),
foreign key (breed_id) references breeds(breed_id)
);

#Table for adopters detail 

create table adopters(
adopter_id int primary key not null auto_increment,
adopter_name varchar(100),
adopter_contact varchar(50),
adopter_address varchar(250),
adopter_date date);

#Table for veterinars detail 

create table vets(
vet_id int primary key not null auto_increment,
vet_name varchar(100),
specialization varchar(100),
vet_phone varchar(20),
vet_Email varchar(200)
);

#Table for health records

create table health_records(
record_id int primary key not null auto_increment,
pet_id int,
vet_id int,
visit_date date,
diagnosis text,
prescriptions text,
foreign key (pet_id) references pets(pet_id),
foreign key (vet_id) references vets(vet_id)
); 

#Table for adoption requests

create table adoption_request(
request_id int primary key not null auto_increment,
adopter_id int,
pet_id int,
pet_status varchar(20),
foreign key (adopter_id) references adopters(adopter_id),
foreign key (pet_id) references pets(pet_id)
); 

#Data added for breeds table

insert into breeds(breed_name, breed_type) values 
('Labrodor Retriever', 'Dog'),
('German Shepherd','Dog'),
('Persian','Cat'),
('Siamese','Cat'),
('Golden Retriever','Dog'),
('pug','Dog'),
('Rabbit Brown', 'Rabbit'),
('Beagle','Dog'),
('Rottweiler','Dog'),
('Finch', 'Bird'),
('Maine Coon', 'Cat'),
('Himalayan', 'Cat'),
('Amarican Rabbit', 'Rabbit'),
('Bull dog','Dog'),
('Cockatiel', 'Bird'),
('Parakeet', 'Bird'),
('Husky', 'Dog'),
('Doberman', 'Dog'),
('Beveren Rabbit', 'Rabbit'),
('Shih Tzu', 'Dog'),
('Bengal', 'Cat'),
('Lovebird', 'Bird'),
('Rabbit White', 'Rabbit');

#Data added for pets table

insert into pets(pet_name, breed_id, age, gender, health_status, adoption_status) values
 ('Max', 1, 2, 'Male', 'Healthy', 'Available'),
 ('Bella', 2, 3, 'Female', 'Vaccinated', 'Adopted'),
 ('Lucy', 3, 1, 'Female', 'Healthy', 'Available'),
 ('Simba', 4, 2, 'Male', 'Minor Cold', 'Available'),
 ('Charlie', 5, 4, 'Male', 'Healthy', 'Adopted'),
 ('Milo', 6, 2, 'Male', 'Healthy', 'Available'),
 ('Coco', 7, 1, 'Female', 'Injured Leg', 'Available'),
 ('Rocky', 8, 5, 'Male', 'Vaccinated', 'Adopted'),
 ('Daisy', 9, 3, 'Female', 'Healthy', 'Available'),
 ('Sky', 10, 1, 'Male', 'Healthy', 'Available'),
 ('Luna', 11, 2, 'Female', 'Minor Allergy', 'Adopted'),
 ('Mochi', 12, 4, 'Female', 'Healthy', 'Available'),
 ('Snowy', 13, 1, 'Male', 'Healthy', 'Available'),
 ('Bruno', 14, 3, 'Male', 'Vaccinated', 'Adopted'),
 ('Sunny', 15, 2, 'Male', 'Healthy', 'Available'),
 ('Kiwi', 16, 1, 'Female', 'Healthy', 'Available'),
 ('Nova', 17, 5, 'Female', 'Minor Cold', 'Adopted'),
 ('Zeus', 18, 4, 'Male', 'Healthy', 'Available'),
 ('Fluffy', 19, 1, 'Female', 'Healthy', 'Available'),
 ('Choco', 20, 2, 'Male', 'Vaccinated', 'Adopted'),
 ('Tiger', 21, 3, 'Male', 'Healthy', 'Available'),
 ('Ruby', 22, 1, 'Female', 'Minor Allergy', 'Available'),
 ('Snowball', 23, 2, 'Male', 'Healthy', 'Adopted');

#Data added for adopters table
 
insert into adopters (adopter_name, adopter_contact, adopter_address, adopter_date) values
('Arjun', '9876543210', 'Chennai, TN', '2024-01-15'),
('Priya', '9123456789', 'Bangalore, KA', '2024-01-20'),
('Rahul', '9988776655', 'Delhi', '2024-01-22'),
('Amar', '9812345678', 'Mumbai, MH', '2024-02-01'),
('Vikram', '9123987654', 'Kolkata, WB', '2024-02-05'),
('Aishwarya', '9001122334', 'Hyderabad, TS', '2024-02-07'),
('Karthik', '9112233445', 'Kochi, KL', '2024-02-10'),
('Leo Das', '9776655443', 'Guwahati, AS', '2024-02-12'),
('Sanjay', '9345678123', 'Pune, MH', '2024-02-15'),
('Anita', '9456123789', 'Lucknow, UP', '2024-02-18'),
('Vijay', '9567891234', 'Hyderabad, TS', '2024-02-20'),
('Deva', '9234567810', 'Delhi', '2024-02-22'),
('Manoj', '9654321876', 'Trivandrum, KL', '2024-02-25'),
('Divya', '9765432187', 'Jaipur, RJ', '2024-02-28'),
('Suresh', '9876123450', 'Chennai, TN', '2024-03-01'),
('Pooja', '9123098765', 'Bangalore, KA', '2024-03-05'),
('Ravi', '9345612789', 'Indore, MP', '2024-03-07'),
('Geeta', '9456123098', 'Delhi', '2024-03-10'),
('Meena', '9567894301', 'Kanpur, UP', '2024-03-12'),
('Swathi', '9765432109', 'Chennai, TN', '2024-03-15'),
('Shankar', '9876012345', 'Bhopal, MP', '2024-03-18'),
('Anjali', '9123456098', 'Patna, BR', '2024-03-20'),
('Deepak', '9988771122', 'Delhi', '2024-03-22');

#Data added for vets table
 
insert into vets(vet_name, specialization, vet_phone, vet_Email) values
('Dr. Kavya', 'Cardiology', '9654321006', 'kavya.b@vetcare.com'), 
('Dr. Sutakar', 'Surgery', '9080665031', 'sutakarsj@vetcare.com'),
('Dr. Aditya', 'Orthopedics', '9988776003', 'aditya.v@vetcare.com'),
('Dr. Nisha', 'Dermatology', '9876543004', 'nisha.k@vetcare.com'),
('Dr. Harsh', 'General Veterinary', '9765432005', 'harsh@vetcare.com'),
('Dr. Raja Vel', 'General Veterinary', '9812345001', 'raja.k@vetcare.com'),
('Dr. Rakesh', 'General Veterinary', '9345678007', 'rakesh@vetcare.com'),
('Dr. Sneha', 'Ophthalmology', '9234567008', 'sneha.n@vetcare.com'),
('Dr. Arvind', 'Dentistry', '9123098009', 'arvind@vetcare.com'),
('Dr. Pallavi', 'Surgery', '9011223010', 'pallavi@vetcare.com'),
('Dr. Tharun kumar', 'Dermatology', '9988112211', 'tharun.c@vetcare.com'),
('Dr. Maha', 'Orthopedics', '9876123412', 'maha@vetcare.com'),
('Dr. Krish', 'General Veterinary', '9765432113', 'krish.rao@vetcare.com'),
('Dr. Ishita', 'Neurology', '9654321014', 'ishita@vetcare.com'),
('Dr. Nambiar', 'Cardiology', '9543210015', 'nambiar.n@vetcare.com'),
('Dr. Priyanka', 'Dermatology', '9432109016', 'priyanka.g@vetcare.com'),
('Dr. Sameer', 'Dentistry', '9321098017', 'sameer@vetcare.com'),
('Dr. Ritu', 'Surgery', '9210987018', 'ritu@vetcare.com'),
('Dr. Yash', 'Orthopedics', '9109876019', 'yash@vetcare.com'),
('Dr. Gopal', 'General Veterinary', '9098765020', 'gopal@vetcare.com'),
('Dr. Anu', 'Dermatology', '9988777021', 'anu@vetcare.com'),
('Dr. Shalini', 'Neurology', '9876543022', 'shalini@vetcare.com'),
('Dr. Mohit', 'General Veterinary', '9765432023', 'mohit@vetcare.com');

#Data added for health records table
 
insert into health_records(pet_id, vet_id, visit_date, diagnosis, prescriptions) values
 (1, 1, '2024-01-20', 'General Checkup', 'Vitamins'),
 (2, 2, '2024-01-22', 'Skin Rash', 'Ointment'),
 (3, 3, '2024-01-25', 'Fracture', 'Cast'),
 (4, 4, '2024-01-28', 'Allergy', 'Antihistamines'),
 (5, 5, '2024-02-01', 'General Checkup', 'Multivitamins'),
 (6, 6, '2024-02-03', 'Heart Murmur', 'Medication'),
 (7, 7, '2024-02-05', 'General Weakness', 'Supplements'),
 (8, 8, '2024-02-08', 'Eye Infection', 'Eye Drops'),
 (9, 9, '2024-02-10', 'Dental Issue', 'Tooth Extraction'),
 (10, 10, '2024-02-12', 'Minor Surgery', 'Antibiotics'),
 (11, 11, '2024-02-15', 'Skin Allergy', 'Ointment'),
 (12, 12, '2024-02-17', 'Broken Leg', 'Surgery'),
 (13, 13, '2024-02-20', 'General Checkup', 'Supplements'),
 (14, 14, '2024-02-22', 'Seizure', 'Medication'),
 (15, 15, '2024-02-25', 'Heart Checkup', 'Tablets'),
 (16, 16, '2024-02-28', 'Dental Cleaning', 'Mouthwash'),
 (17, 17, '2024-03-02', 'Surgery Followup', 'Antibiotics'),
 (18, 18, '2024-03-05', 'Fracture', 'Bandage'),
 (19, 19, '2024-03-08', 'General Checkup', 'Vitamins'),
 (20, 20, '2024-03-10', 'Skin Infection', 'Ointment'),
 (21, 21, '2024-03-12', 'General Checkup', 'Supplements'),
 (22, 22, '2024-03-15', 'Neurological Issue', 'Therapy'),
 (23, 23, '2024-03-18', 'Checkup', 'Vaccination');

#Data added for adoption request table
 
insert into adoption_request (adopter_id, pet_id, pet_status) values
(1, 2, 'Adopted'),
(2, 5, 'Adopted'),
(3, 8, 'Adopted'),
(4, 11, 'Adopted'),
(5, 14, 'Adopted'),
(6, 17, 'Adopted'),
(7, 20, 'Adopted'),
(8, 23, 'Adopted'),
(9, 1, 'Pending'),
(10, 3, 'Pending'),
(11, 4, 'Pending'),
(12, 6, 'Pending'),
(13, 7, 'Pending'),
(14, 9, 'Pending'),
(15, 10, 'Pending'),
(16, 12, 'Pending'),
(17, 13, 'Pending'),
(18, 15, 'Pending'),
(19, 16, 'Pending'),
(20, 18, 'Pending'),
(21, 19, 'Pending'),
(22, 21, 'Pending'),
(23, 22, 'Pending');

