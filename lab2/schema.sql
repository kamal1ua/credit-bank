-- SQLite. Денежные значения в копейках; ставка в базисных пунктах.
PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE Client (
 client_id INTEGER PRIMARY KEY, name TEXT NOT NULL, ownership TEXT NOT NULL,
 address TEXT NOT NULL, phone TEXT NOT NULL, contact_person TEXT NOT NULL,
 UNIQUE(name,address)
);
CREATE TABLE CreditType (
 type_id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE, conditions TEXT NOT NULL,
 rate_bp INTEGER NOT NULL CHECK(rate_bp >= 0), term_months INTEGER NOT NULL CHECK(term_months > 0)
);
CREATE TABLE Loan (
 loan_id INTEGER PRIMARY KEY, client_id INTEGER NOT NULL REFERENCES Client(client_id),
 type_id INTEGER NOT NULL REFERENCES CreditType(type_id), amount INTEGER NOT NULL CHECK(amount > 0),
 rate_bp INTEGER NOT NULL CHECK(rate_bp >= 0), issue_date TEXT NOT NULL,
 due_date TEXT NOT NULL CHECK(due_date > issue_date),
 actual_return_date TEXT CHECK(actual_return_date IS NULL OR actual_return_date >= issue_date)
);
CREATE TABLE Payment (
 payment_id INTEGER PRIMARY KEY, loan_id INTEGER NOT NULL REFERENCES Loan(loan_id),
 payment_date TEXT NOT NULL, amount INTEGER NOT NULL CHECK(amount > 0)
);
CREATE TABLE Penalty (
 penalty_id INTEGER PRIMARY KEY, loan_id INTEGER NOT NULL REFERENCES Loan(loan_id),
 charge_date TEXT NOT NULL, amount INTEGER NOT NULL CHECK(amount > 0)
);
-- Демонстрационные, вымышленные данные.
INSERT INTO Client VALUES
 (1,'Вектор','ООО','Москва, ул. Лесная, 1','+7 000 000-00-01','Иванов И.И.'),
 (2,'Горизонт','АО','Москва, ул. Лесная, 2','+7 000 000-00-02','Петров П.П.'),
 (3,'Маяк','ООО','Москва, ул. Лесная, 3','+7 000 000-00-03','Сидоров С.С.'),
 (4,'Орбита','ПАО','Москва, ул. Лесная, 4','+7 000 000-00-04','Козлов А.А.'),
 (5,'Спектр','ООО','Москва, ул. Лесная, 5','+7 000 000-00-05','Смирнова Е.В.');
INSERT INTO CreditType VALUES
 (1,'Оборотный','Пополнение оборотных средств',1400,6),
 (2,'Инвестиционный','Приобретение оборудования',1500,12),
 (3,'Сезонный','Сезонные расходы',1300,3),
 (4,'Коммерческий','Развитие бизнеса',1600,6),
 (5,'Целевой','Финансирование проекта',1200,9);
INSERT INTO Loan VALUES
 (1,1,1,10000000,1400,'2025-01-10','2025-07-10','2025-07-20'),
 (2,2,2,20000000,1500,'2025-01-10','2026-01-10',NULL),
 (3,3,3,5000000,1300,'2025-03-01','2025-06-01',NULL),
 (4,4,4,15000000,1600,'2025-02-01','2025-08-01',NULL),
 (5,5,5,9000000,1200,'2025-01-01','2025-10-01',NULL);
INSERT INTO Payment VALUES
 (1,1,'2025-04-01',4000000),
 (2,1,'2025-07-20',6000000),
 (3,2,'2025-05-01',5000000),
 (4,3,'2025-06-15',1000000),
 (5,4,'2025-08-10',3000000);
INSERT INTO Penalty VALUES
 (1,1,'2025-07-11',20000),
 (2,2,'2026-01-11',50000),
 (3,3,'2025-06-02',10000),
 (4,4,'2025-08-02',30000),
 (5,5,'2025-10-02',25000);
COMMIT;
-- Остаток основного долга. Штрафы учитываются отдельно.
SELECT l.loan_id, c.name, l.amount - COALESCE(p.paid,0) AS balance_kopecks,
 COALESCE(f.fines,0) AS penalties_kopecks
FROM Loan l JOIN Client c ON c.client_id=l.client_id
LEFT JOIN (SELECT loan_id,SUM(amount) paid FROM Payment GROUP BY loan_id) p ON p.loan_id=l.loan_id
LEFT JOIN (SELECT loan_id,SUM(amount) fines FROM Penalty GROUP BY loan_id) f ON f.loan_id=l.loan_id;
-- Явная транзакция. При повторном выполнении данного блока
-- ограничение PK/UNIQUE вызывает откат всей транзакции.
BEGIN;
INSERT OR ROLLBACK INTO Client VALUES
 (6,'Альфа','ООО','Москва, ул. Лесная, 6','+7 000 000-00-06','Орлов О.О.');
COMMIT;
