USE [master]
GO
/****** Object:  Database [NIRMAL]    Script Date: 3/18/2026 4:03:50 PM ******/
CREATE DATABASE [NIRMAL]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'NIRMAL', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\NIRMAL.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'NIRMAL_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\NIRMAL_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [NIRMAL] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [NIRMAL].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [NIRMAL] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [NIRMAL] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [NIRMAL] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [NIRMAL] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [NIRMAL] SET ARITHABORT OFF 
GO
ALTER DATABASE [NIRMAL] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [NIRMAL] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [NIRMAL] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [NIRMAL] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [NIRMAL] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [NIRMAL] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [NIRMAL] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [NIRMAL] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [NIRMAL] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [NIRMAL] SET  ENABLE_BROKER 
GO
ALTER DATABASE [NIRMAL] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [NIRMAL] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [NIRMAL] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [NIRMAL] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [NIRMAL] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [NIRMAL] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [NIRMAL] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [NIRMAL] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [NIRMAL] SET  MULTI_USER 
GO
ALTER DATABASE [NIRMAL] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [NIRMAL] SET DB_CHAINING OFF 
GO
ALTER DATABASE [NIRMAL] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [NIRMAL] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [NIRMAL] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [NIRMAL] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [NIRMAL] SET QUERY_STORE = ON
GO
ALTER DATABASE [NIRMAL] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [NIRMAL]
GO
/****** Object:  Table [dbo].[Appointment]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Appointment](
	[AppointmentID] [int] IDENTITY(1,1) NOT NULL,
	[DoctorID] [int] NOT NULL,
	[PatientId] [int] NOT NULL,
	[AppointmentDate] [datetime] NOT NULL,
	[AppointmentStatus] [nvarchar](20) NOT NULL,
	[Description] [nvarchar](250) NOT NULL,
	[SpecialRemarks] [nvarchar](100) NOT NULL,
	[Created] [datetime] NOT NULL,
	[Modified] [datetime] NOT NULL,
	[UserID] [int] NOT NULL,
	[TotalConsultedAmount] [decimal](12, 2) NULL,
PRIMARY KEY CLUSTERED 
(
	[AppointmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[city]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[city](
	[CityID] [int] IDENTITY(1,1) NOT NULL,
	[StateID] [int] NOT NULL,
	[CityName] [varchar](100) NOT NULL,
	[STDCode] [varchar](50) NULL,
	[PinCode] [varchar](6) NULL,
	[CreationDate] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[CityName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Country]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Country](
	[CountryId] [int] IDENTITY(1,1) NOT NULL,
	[CountryName] [varchar](100) NOT NULL,
	[CountryCode] [varchar](100) NULL,
	[CreationDate] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CountryId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[CountryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Department]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Department](
	[DepartmentID] [int] IDENTITY(1,1) NOT NULL,
	[DepartmentName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](250) NULL,
	[IsActive] [bit] NOT NULL,
	[Created] [datetime] NOT NULL,
	[Modified] [datetime] NOT NULL,
	[UserID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DepartmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Doctor]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Doctor](
	[DoctorID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
	[Phone] [nvarchar](20) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[Qualification] [nvarchar](100) NOT NULL,
	[Specialization] [nvarchar](100) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Created] [datetime] NOT NULL,
	[Modified] [datetime] NOT NULL,
	[UserID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DoctorID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DoctorDepartment]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DoctorDepartment](
	[DoctorDepartmentID] [int] IDENTITY(1,1) NOT NULL,
	[DoctorID] [int] NOT NULL,
	[DepartmentID] [int] NOT NULL,
	[Created] [datetime] NOT NULL,
	[Modified] [datetime] NOT NULL,
	[UserID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DoctorDepartmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Patient]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Patient](
	[PatientID] [int] IDENTITY(1,1) NOT NULL,
	[PatientName] [nvarchar](100) NOT NULL,
	[DateOfBirth] [datetime] NOT NULL,
	[Gender] [nvarchar](10) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[Phone] [nvarchar](100) NOT NULL,
	[Address] [nvarchar](250) NOT NULL,
	[City] [nvarchar](100) NOT NULL,
	[State] [nvarchar](100) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Created] [datetime] NOT NULL,
	[Modified] [datetime] NOT NULL,
	[UserID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[PatientID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[State]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[State](
	[StateID] [int] IDENTITY(1,1) NOT NULL,
	[CountryID] [int] NOT NULL,
	[StateName] [varchar](100) NOT NULL,
	[StateCode] [varchar](100) NULL,
	[CreationDate] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[StateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[StateName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[User]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User](
	[UserID] [int] IDENTITY(1,1) NOT NULL,
	[UserName] [nvarchar](100) NOT NULL,
	[Password] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[MobileNo] [nvarchar](100) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[Created] [datetime] NULL,
	[Modified] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Appointment] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[city] ADD  DEFAULT (getdate()) FOR [CreationDate]
GO
ALTER TABLE [dbo].[Country] ADD  DEFAULT (getdate()) FOR [CreationDate]
GO
ALTER TABLE [dbo].[Department] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Department] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[Doctor] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Doctor] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[DoctorDepartment] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[Patient] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Patient] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[State] ADD  DEFAULT (getdate()) FOR [CreationDate]
GO
ALTER TABLE [dbo].[User] ADD  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[User] ADD  DEFAULT (getdate()) FOR [Created]
GO
ALTER TABLE [dbo].[Appointment]  WITH CHECK ADD FOREIGN KEY([DoctorID])
REFERENCES [dbo].[Doctor] ([DoctorID])
GO
ALTER TABLE [dbo].[Appointment]  WITH CHECK ADD FOREIGN KEY([PatientId])
REFERENCES [dbo].[Patient] ([PatientID])
GO
ALTER TABLE [dbo].[Appointment]  WITH CHECK ADD FOREIGN KEY([UserID])
REFERENCES [dbo].[User] ([UserID])
GO
ALTER TABLE [dbo].[city]  WITH CHECK ADD FOREIGN KEY([StateID])
REFERENCES [dbo].[State] ([StateID])
GO
ALTER TABLE [dbo].[Department]  WITH CHECK ADD FOREIGN KEY([UserID])
REFERENCES [dbo].[User] ([UserID])
GO
ALTER TABLE [dbo].[Doctor]  WITH CHECK ADD FOREIGN KEY([UserID])
REFERENCES [dbo].[User] ([UserID])
GO
ALTER TABLE [dbo].[DoctorDepartment]  WITH CHECK ADD FOREIGN KEY([DepartmentID])
REFERENCES [dbo].[Department] ([DepartmentID])
GO
ALTER TABLE [dbo].[DoctorDepartment]  WITH CHECK ADD FOREIGN KEY([DoctorID])
REFERENCES [dbo].[Doctor] ([DoctorID])
GO
ALTER TABLE [dbo].[DoctorDepartment]  WITH CHECK ADD FOREIGN KEY([UserID])
REFERENCES [dbo].[User] ([UserID])
GO
ALTER TABLE [dbo].[Patient]  WITH CHECK ADD FOREIGN KEY([UserID])
REFERENCES [dbo].[User] ([UserID])
GO
ALTER TABLE [dbo].[State]  WITH CHECK ADD FOREIGN KEY([CountryID])
REFERENCES [dbo].[Country] ([CountryId])
GO
/****** Object:  StoredProcedure [dbo].[PR_City_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_City_Insert]
	@StateID int,
	@CityName varchar(100),
	@STDCode varchar(50),
	@PinCode varchar(6)
as
begin
	insert into [dbo].[city]
	([StateID],[CityName],[STDCode],[PinCode]) 
	values(@StateID,@CityName,@STDCode,@PinCode)
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_City_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_City_SelectAll]
as
begin
	select 
		[CityID],[CityName],
		city.[StateID],[StateName],
		State.[CountryID],Country.[CountryName],
		[PinCode],[STDCode],
		city.[CreationDate]
	from city 
	inner join State 
	on State.StateID = city.StateID
	inner join Country
	on Country.CountryId = State.CountryID
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_City_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_City_SelectByPK]
@CityID int 
as
begin
	select 
		[CityID],[CityName],
		city.[StateID],[StateName],
		State.[CountryID],Country.[CountryName],
		[PinCode],[STDCode],
		city.[CreationDate]
	from city 
	inner join State 
	on State.StateID = city.StateID
	inner join Country
	on Country.CountryId = State.CountryID
	where CityID = @CityID
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_City_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_City_UpdateByPK]
	@CityID int,
	@CityName varchar(100),
	@StateID int,	
	@STDCode varchar(50),
	@PinCode varchar(6)
as
begin
	update [dbo].[city]
	set 
		[StateID]=@StateID,
		[CityName]=@CityName,
		[STDCode]=@STDCode,
		[PinCode]=@PinCode
	where [CityID] = @CityID
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_Country_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_Country_Insert]
	@CountryName varchar(100),
	@CountryCode varchar(100)
as
begin
	insert into [dbo].[Country]
	([CountryName],[CountryCode]) 
	values(@CountryName,@CountryCode)
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_Country_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_Country_SelectAll]
as
begin
	select * from Country
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_Country_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_Country_SelectByPK]
@CountryId int 
as
begin
	select * from Country
	where CountryId = @CountryId
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_Country_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_Country_UpdateByPK]
	@CountryId int,
	@CountryName varchar(100),
	@CountryCode varchar(100)
as
begin
	update [dbo].[Country]
	set
		[CountryName]=@CountryName,
		[CountryCode]=@CountryCode
	where [CountryId]=@CountryId
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_State_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

create procedure [dbo].[PR_State_Insert]
	@CountryId int,
	@StateName varchar(100),
	@StateCode varchar(100)
as
begin
	insert into [dbo].[State]
	([CountryID],[StateName],[StateCode]) 
	values(@CountryId,@StateName,@StateCode)
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_State_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[PR_State_SelectAll]
as
begin
	select 
		[StateID],[StateName],
		s.[CountryID],c.[CountryName],
		[StateCode],s.[CreationDate]
	from State s
	inner join Country c
	on c.CountryId = s.CountryID
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_State_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

create procedure [dbo].[PR_State_SelectByPK]
@StateID int 
as
begin
	select 
		[StateID],[StateName],
		s.[CountryID],c.[CountryName],
		[StateCode],s.[CreationDate]
	from State s
	inner join Country c
	on c.CountryId = s.CountryID
	where StateID = @StateID
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_State_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

create procedure [dbo].[PR_State_UpdateByPK]
	@StateId int,
	@CountryId int,
	@StateName varchar(100),
	@StateCode varchar(100)
as
begin
	update [dbo].[State]
	set
		[CountryID]=@CountryId,
		[StateName]=@StateName,
		[StateCode]=@StateCode
	where [StateID]=@StateId
end;
GO
/****** Object:  StoredProcedure [dbo].[PR_User_ValidateLogin]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[PR_User_ValidateLogin]
    @UserName VARCHAR(50),
    @Password VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        UserID,
        UserName,
        Email
    FROM 
        [dbo].[User] -- Replace with your actual table name
    WHERE 
        UserName = @UserName
        AND Password = @Password; -- Make sure passwords are stored securely (hashed) in production
END
GO
/****** Object:  StoredProcedure [dbo].[SP_Appointment_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Appointment_DeleteByPK]
    @AppointmentID INT
AS
BEGIN
    DELETE FROM Appointment
    WHERE AppointmentID = @AppointmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Appointment_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Appointment_Insert]
    @DoctorID INT,
    @PatientID int,
    @AppointmentDate DATETIME,
    @AppointmentStatus NVARCHAR(20),
    @Description NVARCHAR(250),
    @SpecialRemarks NVARCHAR(100),
    @Modified DATETIME,
    @UserID INT,
    @TotalConsultedAmount DECIMAL(12,2) = NULL
AS
BEGIN
    INSERT INTO Appointment (
        DoctorID,
	PatientId,
        AppointmentDate,
        AppointmentStatus,
        Description,
        SpecialRemarks,
        Created,
        Modified,
        UserID,
        TotalConsultedAmount
    )
    VALUES (
        @DoctorID,
		@PatientID,
        @AppointmentDate,
        @AppointmentStatus,
        @Description,
        @SpecialRemarks,
        GETDATE(),
        @Modified,
        @UserID,
        @TotalConsultedAmount
    );

    SELECT SCOPE_IDENTITY() AS NewAppointmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Appointment_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Appointment_SelectAll]
AS
BEGIN
    SELECT 
        a.AppointmentID,
        a.DoctorID,
        d.Name, -- Doctor Name
        a.PatientID,
        p.PatientName,
        a.AppointmentDate,
        a.AppointmentStatus,
        a.Description,
        a.SpecialRemarks,
        a.Created,
        a.Modified,
        a.UserID,
        a.TotalConsultedAmount,
        d.Email,
        d.Specialization
    FROM Appointment a
    INNER JOIN Doctor d ON a.DoctorID = d.DoctorID
    INNER JOIN Patient p ON a.PatientID = p.PatientID
    INNER JOIN [User] u ON a.UserID = u.UserID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Appointment_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Appointment_SelectByPK]
    @AppointmentID INT
AS
BEGIN
    SELECT 
        a.AppointmentID,
        a.DoctorID,
        d.Name,
        a.PatientID,
        p.PatientName,
        a.AppointmentDate,
        a.AppointmentStatus,
        a.Description,
        a.SpecialRemarks,
        a.Created,
        a.Modified,
        a.UserID,
        a.TotalConsultedAmount,
        d.Email,
        d.Specialization
    FROM Appointment a
    INNER JOIN Doctor d ON a.DoctorID = d.DoctorID
    INNER JOIN Patient p ON a.PatientID = p.PatientID
    INNER JOIN [User] u ON a.UserID = u.UserID
    WHERE a.AppointmentID = @AppointmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Appointment_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Appointment_UpdateByPK]
    @AppointmentID INT,
    @DoctorID INT,
    @PatientID INT,
    @AppointmentDate DATETIME,
    @AppointmentStatus NVARCHAR(20),
    @Description NVARCHAR(250),
    @SpecialRemarks NVARCHAR(100),
    @Modified DATETIME,
    @UserID INT,
    @TotalConsultedAmount DECIMAL(5,2) = NULL
AS
BEGIN
    UPDATE Appointment
    SET
        DoctorID = @DoctorID,
        PatientID = @PatientID,
        AppointmentDate = @AppointmentDate,
        AppointmentStatus = @AppointmentStatus,
        Description = @Description,
        SpecialRemarks = @SpecialRemarks,
        Modified = @Modified,
        UserID = @UserID,
        TotalConsultedAmount = @TotalConsultedAmount
    WHERE AppointmentID = @AppointmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Dashboard_Counts]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Dashboard_Counts]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        (SELECT COUNT(*) FROM Doctor) AS TotalDoctors,
        (SELECT COUNT(*) FROM Patient) AS TotalPatients,
        (SELECT COUNT(*) FROM Department) AS TotalDepartments,
        (SELECT COUNT(*) FROM Appointment) AS TotalAppointments;
END
GO
/****** Object:  StoredProcedure [dbo].[SP_Department_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Department_DeleteByPK]
    @DepartmentID INT
AS
BEGIN
    DELETE FROM Department
    WHERE DepartmentID = @DepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Department_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Department_Insert]
    @DepartmentName NVARCHAR(100),
    @Description NVARCHAR(250) = NULL,
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    INSERT INTO Department (
        DepartmentName,
        Description,
        IsActive,
        Created,
        Modified,
        UserID
    )
    VALUES (
        @DepartmentName,
        @Description,
        @IsActive,
        GETDATE(),
        @Modified,
        @UserID
    );

    SELECT SCOPE_IDENTITY() AS NewDepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Department_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Department_SelectAll]
AS
BEGIN
    SELECT * FROM Department;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Department_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Department_SelectByPK]
    @DepartmentID INT
AS
BEGIN
    SELECT * FROM Department
    WHERE DepartmentID = @DepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Department_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Department_UpdateByPK]
    @DepartmentID INT,
    @DepartmentName NVARCHAR(100),
    @Description NVARCHAR(250) = NULL,
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    UPDATE Department
    SET
        DepartmentName = @DepartmentName,
        Description = @Description,
        IsActive = @IsActive,
        Modified = @Modified,
        UserID = @UserID
    WHERE DepartmentID = @DepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Doctor_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Doctor_DeleteByPK]
    @DoctorID INT
AS
BEGIN
    DELETE FROM Doctor
    WHERE DoctorID = @DoctorID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Doctor_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Doctor_Insert]
    @Name NVARCHAR(100),
    @Phone NVARCHAR(20),
    @Email NVARCHAR(100),
    @Qualification NVARCHAR(100),
    @Specialization NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    INSERT INTO Doctor (
        Name,
        Phone,
        Email,
        Qualification,
        Specialization,
        IsActive,
        Created,
        Modified,
        UserID
    )
    VALUES (
        @Name,
        @Phone,
        @Email,
        @Qualification,
        @Specialization,
        @IsActive,
        GETDATE(),
        @Modified,
        @UserID
    );

    SELECT SCOPE_IDENTITY() AS NewDoctorID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Doctor_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Doctor_SelectAll]
AS
BEGIN
    SELECT * FROM Doctor;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Doctor_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Doctor_SelectByPK]
    @DoctorID INT
AS
BEGIN
    SELECT * FROM Doctor
    WHERE DoctorID = @DoctorID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Doctor_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Doctor_UpdateByPK]
    @DoctorID INT,
    @Name NVARCHAR(100),
    @Phone NVARCHAR(20),
    @Email NVARCHAR(100),
    @Qualification NVARCHAR(100),
    @Specialization NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    UPDATE Doctor
    SET
        Name = @Name,
        Phone = @Phone,
        Email = @Email,
        Qualification = @Qualification,
        Specialization = @Specialization,
        IsActive = @IsActive,
        Modified = @Modified,
        UserID = @UserID
    WHERE DoctorID = @DoctorID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_DoctorDepartment_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_DoctorDepartment_DeleteByPK]
    @DoctorDepartmentID INT
AS
BEGIN
    DELETE FROM DoctorDepartment
    WHERE DoctorDepartmentID = @DoctorDepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_DoctorDepartment_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_DoctorDepartment_Insert]
    @DoctorID INT,
    @DepartmentID INT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    INSERT INTO DoctorDepartment (
        DoctorID,
        DepartmentID,
        Created,
        Modified,
        UserID
    )
    VALUES (
        @DoctorID,
        @DepartmentID,
        GETDATE(),
        @Modified,
        @UserID
    );

    SELECT SCOPE_IDENTITY() AS NewDoctorDepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_DoctorDepartment_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_DoctorDepartment_SelectAll]
AS
BEGIN
    SELECT 
        dd.DoctorDepartmentID,
        dd.DoctorID,
        d.Name,              -- from Doctor table
        dd.DepartmentID,
        dp.DepartmentName,         -- from Department table
        dd.Created,
        dd.Modified,
        dd.UserId
    FROM DoctorDepartment dd
    INNER JOIN Doctor d ON dd.DoctorID = d.DoctorID
    INNER JOIN Department dp ON dd.DepartmentID = dp.DepartmentID
END
GO
/****** Object:  StoredProcedure [dbo].[SP_DoctorDepartment_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_DoctorDepartment_SelectByPK]
    @DoctorDepartmentID INT
AS
BEGIN
    SELECT * FROM DoctorDepartment
    WHERE DoctorDepartmentID = @DoctorDepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_DoctorDepartment_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_DoctorDepartment_UpdateByPK]
    @DoctorDepartmentID INT,
    @DoctorID INT,
    @DepartmentID INT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    UPDATE DoctorDepartment
    SET
        DoctorID = @DoctorID,
        DepartmentID = @DepartmentID,
        Modified = @Modified,
        UserID = @UserID
    WHERE DoctorDepartmentID = @DoctorDepartmentID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Patient_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Patient_DeleteByPK]
    @PatientID INT
AS
BEGIN
    DELETE FROM Patient
    WHERE PatientID = @PatientID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Patient_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Patient_Insert]
    @PatientName NVARCHAR(100),
    @DateOfBirth DATETIME,
    @Gender NVARCHAR(10),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(100),
    @Address NVARCHAR(250),
    @City NVARCHAR(100),
    @State NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    INSERT INTO Patient (
        PatientName,
        DateOfBirth,
        Gender,
        Email,
        Phone,
        Address,
        City,
        State,
        IsActive,
        Created,
        Modified,
        UserID
    )
    VALUES (
        @PatientName,
        @DateOfBirth,
        @Gender,
        @Email,
        @Phone,
        @Address,
        @City,
        @State,
        @IsActive,
        GETDATE(),
        @Modified,
        @UserID
    );

    SELECT SCOPE_IDENTITY() AS NewPatientID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Patient_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Patient_SelectAll]
AS
BEGIN
    SELECT * FROM Patient;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Patient_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_Patient_SelectByPK]
    @PatientID INT
AS
BEGIN
    SELECT * FROM Patient
    WHERE PatientID = @PatientID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_Patient_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_Patient_UpdateByPK]
    @PatientID INT,
    @Name NVARCHAR(100),
    @DateOfBirth DATETIME,
    @Gender NVARCHAR(10),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(100),
    @Address NVARCHAR(250),
    @City NVARCHAR(100),
    @State NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME,
    @UserID INT
AS
BEGIN
    UPDATE Patient
    SET
        Name = @Name,
        DateOfBirth = @DateOfBirth,
        Gender = @Gender,
        Email = @Email,
        Phone = @Phone,
        Address = @Address,
        City = @City,
        State = @State,
        IsActive = @IsActive,
        Modified = @Modified,
        UserID = @UserID
    WHERE PatientID = @PatientID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_User_DeleteByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_User_DeleteByPK]
    @UserID INT
AS
BEGIN
    DELETE FROM [User]
    WHERE UserID = @UserID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_User_Insert]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_User_Insert]
    @UserName NVARCHAR(100),
    @Password NVARCHAR(100),
    @Email NVARCHAR(100),
    @MobileNo NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME
AS
BEGIN
    INSERT INTO [User] (UserName, [Password], Email, MobileNo, IsActive, Created, Modified)
    VALUES (@UserName, @Password, @Email, @MobileNo, @IsActive, GETDATE(), @Modified);

    SELECT SCOPE_IDENTITY() AS NewUserID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_User_SearchByName]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_User_SearchByName]
    @SearchTerm NVARCHAR(100)
AS
BEGIN
    SELECT * FROM [User]
    WHERE UserName LIKE @SearchTerm + '%'
    ORDER BY UserID;
END
GO
/****** Object:  StoredProcedure [dbo].[SP_User_SelectAll]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_User_SelectAll]
AS
BEGIN
    SELECT * FROM [User];
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_User_SelectByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[SP_User_SelectByPK]
    @UserID INT
AS
BEGIN
    SELECT * FROM [User]
    WHERE UserID = @UserID;
END;
GO
/****** Object:  StoredProcedure [dbo].[SP_User_UpdateByPK]    Script Date: 3/18/2026 4:03:51 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[SP_User_UpdateByPK]
    @UserID INT,
    @UserName NVARCHAR(100),
    @Password NVARCHAR(100),
    @Email NVARCHAR(100),
    @MobileNo NVARCHAR(100),
    @IsActive BIT,
    @Modified DATETIME
AS
BEGIN
    UPDATE [User]
    SET
        UserName = @UserName,
        [Password] = @Password,
        Email = @Email,
        MobileNo = @MobileNo,
        IsActive = @IsActive,
        Modified = @Modified
    WHERE UserID = @UserID;
END;
GO
USE [master]
GO
ALTER DATABASE [NIRMAL] SET  READ_WRITE 
GO
