--Q1: Which artist made each album?
SELECT al.Title, ar.Name AS Artist
FROM Album al
JOIN Artist ar ON al.ArtistId = ar.ArtistId;
/*For Those About To Rock We Salute You	AC/DC
Balls to the Wall	Accept
Restless and Wild	Accept
Let There Be Rock	AC/DC
Big Ones	Aerosmith
*/

--Q2: Which genre does each track belong to?
SELECT t.Name AS Track, g.Name AS Genre
FROM Track t
JOIN Genre g ON t.GenreId = g.GenreId;
/*For Those About To Rock (We Salute You) Rock
Balls to the Wall Rock
Fast As a Shark Rock
Restless and Wild Rock
Princess of the Dawn Rock
*/

--Q3: Which customer placed each invoice?
SELECT i.InvoiceId, c.FirstName || ' ' || c.LastName AS Customer, i.Total
FROM Invoice i
JOIN Customer c ON i.CustomerId = c.CustomerId;
/*1	Leonie Köhler	1.98
2	Bjørn Hansen	3.96
3	Daan Peeters	5.94
4	Mark Philips	8.91
5	John Gordon	13.86
*/

--Q4: How many tracks are in each genre?
SELECT g.Name AS Genre, COUNT(*) AS TotalTracks
FROM Track t
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY TotalTracks DESC;
/*Rock	1297
Latin	579
Metal	374
Alternative & Punk	332
Jazz	130
*/

--Q5: How much has each customer spent?
SELECT c.FirstName || ' ' || c.LastName AS Customer, ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Invoice i
JOIN Customer c ON i.CustomerId = c.CustomerId
GROUP BY c.CustomerId
ORDER BY TotalSpent DESC;
/*Helena Holý	49.62
Richard Cunningham	47.62
Luis Rojas	46.62
Ladislav Kovács	45.62
Hugh O'Reilly	45.62
*/