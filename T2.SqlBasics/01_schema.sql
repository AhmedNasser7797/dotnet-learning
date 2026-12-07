
USE master;
GO
IF DB_ID('PharmaCrm') IS NOT NULL
BEGIN
    ALTER DATABASE PharmaCrm SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE PharmaCrm;
END
GO
CREATE DATABASE PharmaCrm;
GO
USE PharmaCrm;
GO
CREATE SCHEMA crm;
GO
CREATE TABLE crm.Doctors
(
	Id INT IDENTITY(1,1) NOT NULL,
	Name NVARCHAR(40) NOT NULL,
	RegistrationNumber VARCHAR(20) NOT NULL,
	City NVARCHAR(20) NULL,
	Speciality NVARCHAR(20) NULL,

	  CONSTRAINT PK_Doctors PRIMARY KEY (Id),
	  CONSTRAINT UQ_Doctors_RegistrationNumber UNIQUE (RegistrationNumber)



);


CREATE TABLE crm.Reps
(
		
		Id INT IDENTITY(1,1) NOT NULL,
		Name NVARCHAR(40) NOT NULL,
		Email VARCHAR(50) NOT NULL,
		Phone VARCHAR(20)  NULL,
		HireDate DATE NOT NULL,
		IsActive Bit NOT NULL CONSTRAINT DF_Reps_IsActive Default(1) ,

		CONSTRAINT PK_Reps PRIMARY KEY(Id),
		CONSTRAINT UQ_Reps_Email UNIQUE (Email)



);


CREATE TABLE crm.Visits
(
	Id UNIQUEIDENTIFIER  NOT NULL CONSTRAINT DF_Visits_Id Default(NEWID()),
	DoctorId INT NOT NULL,
	RepId INT NOT NULL,
	CheckInTime DATETIME2 NOT NULL,
	CheckOutTime DATETIME2 Null,
	WaitingTime INT NOT NULL CONSTRAINT DF_Visits_WaitingTime DEFAULT (0),
	Notes NVARCHAR(500) NULL,

	CONSTRAINT CK_Visits_WaitingTime CHECK (WaitingTime >= 0),

		CONSTRAINT CK_Visits_CheckOutTime CHECK (CheckOutTime IS NULL or CheckOutTime>CheckInTime),


	CONSTRAINT PK_Visits PRIMARY KEY(Id),
	-- -- NO ACTION: visits are the rep's work history and feed reports;
	CONSTRAINT FK_Visits_Doctors FOREIGN KEY (DoctorId) REFERENCES crm.Doctors (Id) ON DELETE NO ACTION,

		-- NO ACTION because: -- deleting a doctor must not erase them. Use soft delete instead.
	CONSTRAINT FK_Visits_Reps FOREIGN KEY (RepId) REFERENCES crm.Reps(Id) ON DELETE NO ACTION


);