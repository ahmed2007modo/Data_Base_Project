-- Block headers (-- Q1: ...) are read by tools/build_report.py. Q = query, D = data change, E = expected error.
-- Q1: SELECT - list all clubs
SELECT club_name, city, league FROM Clubs;
-- Q2: WHERE + ORDER BY - forwards sorted by name
SELECT player_name, nationality FROM Players WHERE position = 'FW' ORDER BY player_name;
-- Q3: ORDER BY + LIMIT - three highest seasonal budgets
SELECT club_name, seasonal_budget FROM Clubs ORDER BY seasonal_budget DESC LIMIT 3;
-- Q4: INNER JOIN - players of one club
SELECT p.player_name, p.position FROM Players p INNER JOIN Clubs c ON c.club_id = p.club_id WHERE c.club_name = 'Real Madrid';
-- Q5: LEFT JOIN + GROUP BY + COUNT - squad size per club (Juventus has none)
SELECT c.club_name, COUNT(p.player_id) AS players FROM Clubs c LEFT JOIN Players p ON p.club_id = c.club_id GROUP BY c.club_id, c.club_name ORDER BY players DESC, c.club_name;
-- Q6: Multi-table JOIN - transfers with player and club names
SELECT t.transfer_id, p.player_name, f.club_name AS from_club, b.club_name AS to_club, t.fee FROM Transfers t JOIN Players p ON p.player_id = t.player_id JOIN Clubs f ON f.club_id = t.from_club_id JOIN Clubs b ON b.club_id = t.to_club_id ORDER BY t.fee DESC;
-- Q7: SUM + GROUP BY + HAVING - total spending per buying club
SELECT c.club_name, SUM(t.fee) AS total_spent FROM Transfers t JOIN Clubs c ON c.club_id = t.to_club_id GROUP BY c.club_id, c.club_name HAVING SUM(t.fee) > 40 ORDER BY total_spent DESC;
-- Q8: Aggregate functions - fee statistics
SELECT COUNT(*) AS transfers, MIN(fee) AS min_fee, MAX(fee) AS max_fee, ROUND(AVG(fee),2) AS avg_fee FROM Transfers;
-- Q9: Many-to-many - clubs per competition
SELECT e.comp_name, COUNT(*) AS clubs, GROUP_CONCAT(c.club_name) AS club_list FROM European_Competitions e JOIN Club_Competitions cc ON cc.comp_id = e.comp_id JOIN Clubs c ON c.club_id = cc.club_id GROUP BY e.comp_id, e.comp_name;
-- Q10: Subquery - clubs with above-average budget
SELECT club_name, seasonal_budget FROM Clubs WHERE seasonal_budget > (SELECT AVG(seasonal_budget) FROM Clubs) ORDER BY seasonal_budget DESC;
-- Q11: Self-referencing joins - match results with club names
SELECT m.match_date, h.club_name AS home, m.home_goals, m.away_goals, a.club_name AS away FROM Matches m JOIN Clubs h ON h.club_id = m.home_club_id JOIN Clubs a ON a.club_id = m.away_club_id WHERE m.comp_id = 2 ORDER BY m.match_date;
-- Q12: Players whose club plays in the Europa League
SELECT DISTINCT p.player_name, c.club_name FROM Players p JOIN Clubs c ON c.club_id = p.club_id JOIN Club_Competitions cc ON cc.club_id = c.club_id JOIN European_Competitions e ON e.comp_id = cc.comp_id WHERE e.comp_name = 'UEFA Europa League' ORDER BY c.club_name, p.player_name;
-- Q13: LEFT JOIN + IS NULL - players with no recorded transfer
SELECT p.player_name FROM Players p LEFT JOIN Transfers t ON t.player_id = p.player_id WHERE t.transfer_id IS NULL ORDER BY p.player_name LIMIT 5;
-- D1: INSERT - record a new transfer, then verify
INSERT INTO Transfers VALUES (7,12,6,5,'2024-07-01',90.00);
SELECT transfer_id, player_id, from_club_id, to_club_id, fee FROM Transfers WHERE transfer_id = 7;
-- D2: UPDATE - raise Arsenal's budget by 10 percent
UPDATE Clubs SET seasonal_budget = ROUND(seasonal_budget * 1.10, 2) WHERE club_name = 'Arsenal';
SELECT club_name, seasonal_budget FROM Clubs WHERE club_name = 'Arsenal';
-- D3: DELETE - remove a match, then count remaining
DELETE FROM Matches WHERE match_id = 10;
SELECT COUNT(*) AS matches_left FROM Matches;
-- E1: CHECK constraint - transfer to the same club
INSERT INTO Transfers VALUES (8,3,2,2,'2024-07-01',10.00);
-- E2: FOREIGN KEY - player with a non-existent club
INSERT INTO Players VALUES (17,'Test Player','FW','Spain','2000-01-01',99);
-- E3: ON DELETE RESTRICT - delete a club that still has players
DELETE FROM Clubs WHERE club_id = 1;
