CREATE DATABASE Session10;
USE Session10;
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number VARCHAR(10),
    HIV_Status VARCHAR(20),
    Mental_Health_History TEXT
);

INSERT INTO Patients VALUES
(1, 'Nguyen Van A', 30, '101A', 'Negative', 'None'),
(2, 'Tran Thi B', 25, '102B', 'Positive', 'Depression'),
(3, 'Le Van C', 40, '103C', 'Negative', 'Anxiety');

CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;