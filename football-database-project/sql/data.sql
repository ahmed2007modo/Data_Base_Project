-- DEMONSTRATION DATA: club/player names are real, but budgets, fees, match results and
-- some transfer movements are illustrative values created for this academic project.
INSERT INTO Clubs VALUES
(1,'Real Madrid','Madrid','Spain','La Liga',780.00),
(2,'FC Barcelona','Barcelona','Spain','La Liga',640.00),
(3,'Bayern Munich','Munich','Germany','Bundesliga',700.00),
(4,'Borussia Dortmund','Dortmund','Germany','Bundesliga',420.00),
(5,'Manchester City','Manchester','England','Premier League',830.00),
(6,'Arsenal','London','England','Premier League',720.00),
(7,'Paris Saint-Germain','Paris','France','Ligue 1',800.00),
(8,'Inter Milan','Milan','Italy','Serie A',500.00),
(9,'Juventus','Turin','Italy','Serie A',450.00);
INSERT INTO European_Competitions VALUES
(1,'UEFA Champions League',1),(2,'UEFA Europa League',2),(3,'UEFA Conference League',3);
INSERT INTO Players VALUES
(1,'Jude Bellingham','MF','England','2003-06-29',1),
(2,'Vinicius Junior','FW','Brazil','2000-07-12',1),
(3,'Pedri','MF','Spain','2002-11-25',2),
(4,'Robert Lewandowski','FW','Poland','1988-08-21',2),
(5,'Jamal Musiala','MF','Germany','2003-02-26',3),
(6,'Harry Kane','FW','England','1993-07-28',3),
(7,'Julian Brandt','MF','Germany','1996-05-02',4),
(8,'Gregor Kobel','GK','Switzerland','1997-12-06',4),
(9,'Erling Haaland','FW','Norway','2000-07-21',5),
(10,'Kevin De Bruyne','MF','Belgium','1991-06-28',5),
(11,'Bukayo Saka','FW','England','2001-09-05',6),
(12,'Declan Rice','MF','England','1999-01-14',6),
(13,'Ousmane Dembele','FW','France','1997-05-15',7),
(14,'Marquinhos','DF','Brazil','1994-05-14',7),
(15,'Lautaro Martinez','FW','Argentina','1997-08-22',8),
(16,'Nicolo Barella','MF','Italy','1997-02-07',8);
INSERT INTO Club_Competitions VALUES
(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(2,2),(4,2),(6,2),(9,3);
INSERT INTO Matches VALUES
(1,1,1,3,'2024-04-09',2,2),(2,1,3,1,'2024-05-08',1,1),(3,1,5,6,'2024-03-12',3,1),
(4,1,6,5,'2024-04-16',0,2),(5,1,7,2,'2024-04-10',2,3),(6,1,2,7,'2024-04-16',1,4),
(7,1,4,8,'2024-02-20',1,0),(8,1,8,4,'2024-03-05',2,2),(9,2,4,6,'2024-03-14',1,3),(10,2,6,4,'2024-03-21',2,0);
INSERT INTO Transfers VALUES
(1,1,4,1,'2023-06-14',103.00),(2,9,4,5,'2022-06-13',60.00),(3,4,3,2,'2022-07-19',45.00),
(4,13,2,7,'2023-08-12',50.00),(5,7,9,4,'2019-07-01',25.00),(6,15,9,8,'2018-07-01',22.00);
