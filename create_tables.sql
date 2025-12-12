DROP DATABASE IF EXISTS art_museum;
CREATE DATABASE art_museum;
USE art_museum;


CREATE TABLE ART_OBJECT (
    Id_no       INT PRIMARY KEY,
    Artist      VARCHAR(100),
    Year        INT,
    Title       VARCHAR(200),
    Description TEXT,
    Origin      VARCHAR(100),
    Epoch       VARCHAR(100)
   
);


CREATE TABLE COLLECTIONS (
    Name        VARCHAR(100) PRIMARY KEY,
    Type        VARCHAR(100),
    Description TEXT,
    Address     VARCHAR(200),
    Phone       VARCHAR(20),
    Contact_person VARCHAR(100)        
);


CREATE TABLE EXHIBITION (
    Name        VARCHAR (100) PRIMARY KEY,
    Start_date  DATE,
    End_date    DATE  
);


CREATE TABLE ARTIST (
    Name        VARCHAR(100) PRIMARY KEY,
    Date_born   DATE NULL,
    Date_died   DATE NULL,
    Country_of_origin VARCHAR(100),
    Epoch       VARCHAR(100),
    Main_style  VARCHAR(100),
    Description TEXT
);


CREATE TABLE PAINTING (
    Id_no   INT PRIMARY KEY,
    Paint_type VARCHAR(100),
    Drawn_on    VARCHAR(100),
    Style  VARCHAR(100),
    CONSTRAINT fk_painting_artobject
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
);


CREATE TABLE STATUE (
    Id_no       INT PRIMARY KEY,
    Material    VARCHAR(100),
    Height      DECIMAL(8,2),
    Weight      DECIMAL(8,2),
    Style       VARCHAR(100),
    CONSTRAINT fk_statue_artobject
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
);


CREATE TABLE SCULPTURE (
    Id_no       INT PRIMARY KEY,
    Material    VARCHAR(100),
    Height      DECIMAL(8,2),
    Weight      DECIMAL(8,2),
    Style       VARCHAR(100),
    CONSTRAINT fk_sculpture_artobject
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
);




CREATE TABLE OTHER (
    Id_no       INT PRIMARY KEY,
    Type        VARCHAR(100),
    Style       VARCHAR(100),
    CONSTRAINT fk_other_art
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
);


CREATE TABLE BORROWED (
    Id_no       INT PRIMARY KEY,
    Collection_name VARCHAR(100),
    Date_borrowed   DATE,
    Date_returned   DATE,
    CONSTRAINT fk_borrow_artobject
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE,
    CONSTRAINT fk_borrow_collection
        FOREIGN KEY (Collection_name) REFERENCES COLLECTIONS(Name) ON DELETE CASCADE
);


CREATE TABLE PERMANENT_COLLECTION (
    Id_no       INT PRIMARY KEY,
    Date_acquired DATE,
    Status       VARCHAR(50),
    Cost        DECIMAL(12,2),
    CONSTRAINT fk_perm_artobject
        FOREIGN KEY (Id_no) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
);






CREATE TABLE EXHIBITION_ITEMS (
    Exhibition_name     VARCHAR(100),
    Art_id      INT,
    PRIMARY KEY (Exhibition_name, Art_id),
    CONSTRAINT fk_exitems_exhibition
        FOREIGN KEY (Exhibition_name) REFERENCES EXHIBITION(Name) ON DELETE CASCADE,
    CONSTRAINT fk_exitems_art
        FOREIGN KEY (Art_id) REFERENCES ART_OBJECT(Id_no) ON DELETE CASCADE
   
);





