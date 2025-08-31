#1. Stwórz Bazę Pracownicy/Jeżeli ją już masz, zaktualizuj wpisy w tabelach.
CREATE DATABASE PRACOWNICY;
#2. Stwórz Tabelę Pracownicy z pięcioma kolumnami, a także dobierz i ustaw dla każdej CONSTRAINTS:
CREATE table PRACOWNICY(
ID INT PRIMARY KEY auto_increment NOT NULL,
IMIĘ TEXT,
NAZWISKO TEXT,
WIEK INTEGER,
KURS TEXT);
#3. Każdą tabelę uzupełnij danymi z załącznika, lub zaktualizuj.
INSERT INTO PRACOWNICY (IMIĘ,NAZWISKO,WIEK,KURS) VALUES
('Anna', 'NOWAK', 34, 'DS.'),
('Roman', 'KOWALSKI', 42, 'DS.'),
('Tomasz', 'WIŚNIEWSKI', 33, 'DS.'),
('Agata', 'WÓJCIK', 43, 'DS.'),
('Elżbieta', 'KOWALCZYK', 28, 'Java'),
('Przemysław', 'KAMIŃSKI', 34, 'Java'),
('Robert', 'LEWANDOWSKI', 35, 'Java'),
('Radosław', 'ZIELIŃSKI', 38, 'Java'),
('Anna', 'WOŹNIAK', 26, 'Java'),
('Robert', 'SZYMAŃSKI', 34, 'Java'),
('Radosław', 'DĄBROWSKI', 35, 'UX'),
('Robert', 'KOZŁOWSKI', 38, 'UX'),
('Joanna', 'MAZUR', 26, 'UX'),
('Radosław', 'JANKOWSKI', 27, 'UX'),
('Patryk', 'LEWANDOWSKI', 28, 'Tester'),
('Patryk', 'ZIELIŃSKI', 28, 'Tester'),
('Andrzej', 'WOŹNIAK', 31, 'Tester'),
('Andrzej', 'LEWANDOWSKI', 30, 'Tester'),
('Roman', 'ZIELIŃSKI', 39, 'Tester'),
('Ewa', 'WOŹNIAK', 31, 'Tester');

#4. Wyświetl listę pracowników o Nazwisku: KOWALCZYK.
select*
from pracownicy
where nazwisko='kowalczyk';
#5. Wyświetl listę pracowników w wieku od 30 lat do 40 lat.
select*
from pracownicy
where wiek between 30 and 40;
#6. Wyświetl listę pracowników, których nazwisko nie zawiera „and”.
select*
from pracownicy
where nazwisko not like'%and%';
#7. Wyświetl listę pracowników z ID od 1 do 7.
select*
from pracownicy
where ID between 1 and 7;
#8. Wyświetl listę pracowników z brakującymi danymi.
select*
from pracownicy
where imię is null
or nazwisko is null
or wiek is null
or kurs is null;
#9. Wyświetl wszystkich pracowników, którzy nie prowadzą żadnego kursu.
select*
from pracownicy
where kurs is null