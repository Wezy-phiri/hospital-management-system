CREATE DATABASE IF NOT EXISTS hospital_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE hospital_management;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL, role ENUM('Administrator','Doctor','Receptionist') NOT NULL DEFAULT 'Administrator', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE doctors (
  id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(120) NOT NULL, specialty VARCHAR(100) NOT NULL,
  phone VARCHAR(30), email VARCHAR(150), room VARCHAR(30), status ENUM('Available','On leave','Busy') DEFAULT 'Available', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE patients (
  id INT AUTO_INCREMENT PRIMARY KEY, patient_no VARCHAR(20) UNIQUE, name VARCHAR(120) NOT NULL, dob DATE, gender ENUM('Male','Female','Other') DEFAULT 'Other', phone VARCHAR(30), email VARCHAR(150), address TEXT, blood_group VARCHAR(5), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE appointments (
  id INT AUTO_INCREMENT PRIMARY KEY, patient_id INT NOT NULL, doctor_id INT NOT NULL, appointment_at DATETIME NOT NULL, reason VARCHAR(255), status ENUM('Scheduled','Checked in','Completed','Cancelled') DEFAULT 'Scheduled', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE, FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE
);
CREATE TABLE bills (
  id INT AUTO_INCREMENT PRIMARY KEY, patient_id INT NOT NULL, description VARCHAR(255) NOT NULL, amount DECIMAL(10,2) NOT NULL, status ENUM('Pending','Paid') DEFAULT 'Pending', due_date DATE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE
);

INSERT INTO users (name,email,password,role) VALUES ('System Administrator','admin@careflow.test','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.','Administrator');
INSERT INTO doctors (name,specialty,phone,email,room,status) VALUES
('Dr. Amelia Morgan','Cardiology','+1 555 0142','amelia@careflow.test','A-204','Available'),('Dr. James Lee','Pediatrics','+1 555 0184','james@careflow.test','B-118','Available'),('Dr. Sofia Rivera','Neurology','+1 555 0168','sofia@careflow.test','C-302','Busy');
INSERT INTO patients (patient_no,name,dob,gender,phone,email,blood_group) VALUES
('PT-1001','Olivia Bennett','1988-04-12','Female','+1 555 0101','olivia@example.test','O+'),('PT-1002','Noah Williams','1975-09-23','Male','+1 555 0102','noah@example.test','A+'),('PT-1003','Emma Carter','1994-01-05','Female','+1 555 0103','emma@example.test','B+');
INSERT INTO appointments(patient_id,doctor_id,appointment_at,reason,status) VALUES (1,1,CONCAT(CURDATE(),' 09:30:00'),'Follow-up consultation','Scheduled'),(2,2,CONCAT(CURDATE(),' 11:00:00'),'Pediatric wellness visit','Checked in'),(3,3,CONCAT(CURDATE(),' 14:15:00'),'Neurology assessment','Scheduled');
INSERT INTO bills(patient_id,description,amount,status,due_date) VALUES (1,'Cardiology consultation',150,'Pending',CURDATE()+INTERVAL 7 DAY),(2,'Wellness check',95,'Paid',CURDATE());
