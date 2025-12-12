USE art_museum;




-- Turn off foreign key checks during cleanup/insert to avoid constraint ordering issues
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;


DELETE FROM EXHIBITION_ITEMS;
DELETE FROM BORROWED;
DELETE FROM PAINTING;
DELETE FROM OTHER;
DELETE FROM ART_OBJECT;
DELETE FROM EXHIBITION;
DELETE FROM COLLECTIONS;
DELETE FROM ARTIST;








INSERT INTO ART_OBJECT (Id_no, Artist, Year, Title, Description, Origin, Epoch)
VALUES
(1,
'Hans Holbein the Younger',
1532,
'Hermann von Wedigh III (died 1560)',
'Renaissance portrait of a Cologne official holding a book',
'Germany',
'Renaissance'),




(2,
'William Michael Harnett',
1888,
'Still life - Violin and Music',
'Realistic portrait of a violin and sheet music hanging from a door',
'United States',
'19th century'),




(3,
'Dave (David Drake)',
1585,
'Storage jar',
'Large pottery jar with a hand written message carved on it',
'United States',
'19th century American'),




(4,
'Leonardo da Vinci',
1503,
'Portrait de Lisa Gherardini (La Jaconde)',
'A portrait of Lisa Gherardini, famously known as Mona Lisa, with her mysterious smile',
'Italy',
'High Renaissance');








INSERT INTO PAINTING (Id_no, Paint_type, Drawn_on, Style)
VALUES
(1, 'Oil and gold', 'Oak panel', 'Renaissance portrait'),
(2, 'Oil', 'Canvas', 'Trompe-l''oeil still life'),
(4, 'Oil', 'Poplar panel', 'High Renaissance portrait');




INSERT INTO OTHER (Id_no, Type, Style)
VALUES
(3, 'Stoneware storage jar', 'Edgefield alkaline-glazed pottery');




INSERT INTO COLLECTIONS (Name, Type, Description, Address, Phone, Contact_person)
VALUES
('The Metropolitan Museum of Art', 'Art Museum', 'Prestigious art museum in New York that organized the Tudors, Cubism, and Edgefield exhibitions', '1000 Fifth Ave. New York, NY 10028', '212-535-7710', NULL),
('Musee du Louvre', 'Art Museum', 'The famous museum in Paris which holds the well-known Mona Lisa portrait', 'Rue de Rivoli, 75001 Paris, France', NULL, NULL);




INSERT INTO EXHIBITION (Name, Start_date, End_date)
VALUES
('The Tudors: Art and Majesty in Renaissance England', '2022-10-10', '2023-01-08'),
('Cubism and the Trompe l''Oeil Tradition', '2022-10-20', '2023-01-22'),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', '2022-09-09', '2023-02-05');




INSERT INTO EXHIBITION_ITEMS (Exhibition_name, Art_id)
VALUES
('The Tudors: Art and Majesty in Renaissance England', 1),
('Cubism and the Trompe l''Oeil Tradition', 2),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', 3);




INSERT INTO BORROWED (Id_no, Collection_name, Date_borrowed, Date_returned)
VALUES
(1, 'The Metropolitan Museum of Art', '2024-01-15', NULL),
(2, 'The Metropolitan Museum of Art', '2024-01-15', NULL),
(3, 'The Metropolitan Museum of Art', '2024-01-15', NULL),
(4, 'Musee du Louvre', '2024-01-15', NULL);








INSERT INTO ARTIST (Name, Date_born, Date_died, Country_of_origin, Epoch, Main_style, Description)
VALUES
('Hans Holbein the Younger', '1497-01-01', '1543-11-01', 'Germany', 'Northern Renaissance', 'Portraiture', 'A Swiss-German painter known for his splendid portraits of the Tudor court'),
('William Michael Harnett', '1848-08-10', '1892-10-29', 'United States/Ireland', '19th Century', 'Still life', 'An Irish/American painter known to paint realistic still lifes'),
('Dave (David Drake)', NULL, NULL, 'United States', '19th Century', 'Stoneware Pottery', 'An enslaved African American from Edgefield known to make and inscribe jars/vessels'),
('Leonardo da Vinci', '1452-04-15', '1519-05-02', 'Italy', 'High Renaissance', 'Painting', 'An Italian Renaissance painter, best known for his work of the Mona Lisa');




-- Re-enable foreign key checks after inserts
SET FOREIGN_KEY_CHECKS = 1;




USE art_museum;








SELECT * FROM ART_OBJECT;
SELECT * FROM PAINTING;
SELECT * FROM OTHER;
SELECT * FROM COLLECTIONS;
SELECT * FROM BORROWED;
SELECT * FROM EXHIBITION;
SELECT * FROM EXHIBITION_ITEMS;
SELECT * FROM ARTIST;













