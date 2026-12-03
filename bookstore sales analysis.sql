CREATE DATABASE bookstore;
use bookstore;

CREATE TABLE authors(
    authorID VARCHAR(5) PRIMARY KEY,
    author_name VARCHAR(50) NOT NULL
);
CREATE TABLE categories(
    categoryID VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    category_description TEXT
);
CREATE TABLE books(
    bookID VARCHAR(5) PRIMARY KEY,
    book_title VARCHAR(50) UNIQUE,
    authorID VARCHAR(5) NOT NULL,
    categoryID VARCHAR(5) NOT NULL,
    publication_year INT NOT NULL,
    price INT NOT NULL,
    FOREIGN KEY (authorID)
    REFERENCES authors(authorID),
    FOREIGN KEY (categoryID)
    REFERENCES categories(categoryID)
);
CREATE TABLE inventory(
    inventoryID VARCHAR(5) PRIMARY KEY,
    bookID VARCHAR(5) NOT NULL,
    stock_quantity INT NOT NULL,
    reorder_level INT NOT NULL,
    warehouse_location VARCHAR(10) NOT NULL,
    last_restocked DATE NOT NULL,
    FOREIGN KEY (bookID)
    REFERENCES books(bookID)
);
CREATE TABLE customers(
    customerID VARCHAR(5) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Female', 'Male') NOT NULL,
    email VARCHAR(50) UNIQUE,
    city VARCHAR(20) NOT NULL,
    country VARCHAR(10) NOT NULL,
    registration_date DATE NOT NULL
);
CREATE TABLE sales(
    saleID VARCHAR(5) PRIMARY KEY,
    customerID VARCHAR(5),
    sale_date DATE NOT NULL,
    amount INT NOT NULL,
    sales_channel VARCHAR(20) NOT NULL,
    order_status ENUM('Completed', 'Pending', 'Cancelled') NOT NULL,
    FOREIGN KEY (customerID)
    REFERENCES customers(customerID)
);
CREATE TABLE orders(
    transactionID VARCHAR(5) PRIMARY KEY,
    saleID VARCHAR(5) NOT NULL,
    bookID VARCHAR(5) NOT NULL,
    quantity INT NOT NULL,
    unit_price INT NOT NULL,
    discount INT NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    payment_status ENUM('Paid', 'Unpaid') NOT NULL,
    FOREIGN KEY (saleID)
    REFERENCES sales(saleID),
    FOREIGN KEY (bookID)
    REFERENCES books(bookID)
);
INSERT INTO authors( authorID, author_name)
VALUES
('A001','Jane Austen'),
('A002','Charles Dickens'),
('A003','Chinua Achebe'),
('A004','Alice Walker'),
('A005','J.R.R. Tolkien'),
('A006','George R.R. Martin'),
('A007','C.S. Lewis'),
('A008','Patrick Rothfuss'),
('A009','Agatha Christie'),
('A010','Arthur Conan Doyle'),
('A011','Stieg Larsson'),
('A012','Tana French'),
('A013','Charlotte Bronte'),
('A014','Diana Gabaldon'),
('A015','Nicholas Sparks'),
('A016','Helen Hoang'),
('A017','Frank Herbert'),
('A018','Isaac Asimov'),
('A019','Ursula K. Le Guin'),
('A020','William Gibson'),
('A021','Markus Zusak'),
('A022','Chimamanda Ngozi Adichie'),
('A023','Ken Follett'),
('A024','Khaled Hosseini'),
('A025','Stephen Hawking'),
('A026','Yuval Noah Harari'),
('A027','Stephen R. Covey'),
('A028','Bill Bryson'),
('A029','Nelson Mandela'),
('A030','Maya Angelou'),
('A031','Anne Frank'),
('A032','Jeannette Walls'),
('A033','Dale Carnegie'),
('A034','James Clear'),
('A035','Charles Duhigg'),
('A036','Carol S. Dweck'),
('A037','Roald Dahl'),
('A038','E.B. White'),
('A039','Eric Carle'),
('A040','Dr. Seuss');

INSERT INTO categories(categoryID, category_name, category_description)
VALUES
('C001','Fiction','Imaginative literary stories'),
('C002','Fantasy','Stories involving magical and supernatural elements'),
('C003','Mystery','Stories involving investigations and mysteries'),
('C004','Romance','Stories focused on romantic relationships'),
('C005','Science Fiction','Stories involving science and future technology'),
('C006','Historical Fiction','Stories set in historical periods'),
('C007','Nonfiction','Fact-based educational and informational books'),
('C008','Biography','Books about the real people''s lives'),
('C009','Self-Help','Books on personal development'),
('C010','Children''s Books','Books written primarily for children');

INSERT INTO books( bookID, book_title, authorID, categoryID, publication_year, price)
VALUES
('B001', 'Pride and Prejudice', 'A001', 'C001', 1813, 4500),
('B002', 'Emma', 'A001', 'C001', 1815, 4200),
('B003', 'Great Expectations', 'A002', 'C001', 1861, 5000),
('B004', 'A Tale of Two Cities', 'A002', 'C001', 1859, 4800),
('B005', 'Things Fall Apart', 'A003', 'C001', 1958, 5500),
('B006', 'No Longer at Ease', 'A003', 'C001', 1960, 5000),
('B007', 'The Color Purple', 'A004', 'C001', 1982, 6000),
('B008', 'Meridian', 'A004', 'C001', 1976, 5500),
('B009', 'The Hobbit', 'A005', 'C002', 1937, 6500),
('B010', 'The Fellowship of the Ring', 'A005', 'C002', 1954, 7500),
('B011', 'A Game of Thrones', 'A006', 'C002', 1996, 8500),
('B012', 'A Clash of Kings', 'A006', 'C002', 1998, 8000),
('B013', 'The Lion the Witch and the Wardrobe', 'A007', 'C002', 1950, 6000),
('B014', 'Prince Caspian', 'A007', 'C002', 1951, 5800),
('B015', 'The Name of the Wind', 'A008', 'C002', 2007, 7500),
('B016', 'The Wise Man''s Fear', 'A008', 'C002', 2011, 8000),
('B017', 'The Murder of Roger Ackroyd', 'A009', 'C003', 1926, 5000),
('B018', 'Murder on the Orient Express', 'A009', 'C003', 1934, 5500),
('B019', 'The Hound of the Baskervilles', 'A010', 'C003', 1902, 4800),
('B020', 'A Study in Scarlet', 'A010', 'C003', 1887, 4500),
('B021', 'The Girl with the Dragon Tattoo', 'A011', 'C003', 2005, 7000),
('B022', 'The Girl Who Played with Fire', 'A011', 'C003', 2006, 6800),
('B023', 'In the Woods', 'A012', 'C003', 2007, 6500),
('B024', 'The Likeness', 'A012', 'C003', 2008, 6200),
('B025', 'Jane Eyre', 'A013', 'C004', 1847, 5000),
('B026', 'Villette', 'A013', 'C004', 1853, 4800),
('B027', 'Outlander', 'A014', 'C004', 1991, 7500),
('B028', 'Dragonfly in Amber', 'A014', 'C004', 1992, 7200),
('B029', 'The Notebook', 'A015', 'C004', 1996, 6000),
('B030', 'A Walk to Remember', 'A015', 'C004', 1999, 5500),
('B031', 'The Kiss Quotient', 'A016', 'C004', 2018, 6500),
('B032', 'The Bride Test', 'A016', 'C004', 2019, 6200),
('B033', 'Dune', 'A017', 'C005', 1965, 8000),
('B034', 'Dune Messiah', 'A017', 'C005', 1969, 7500),
('B035', 'Foundation', 'A018', 'C005', 1951, 6500),
('B036', 'I Robot', 'A018', 'C005', 1950, 6000),
('B037', 'The Left Hand of Darkness', 'A019', 'C005', 1969, 7000),
('B038', 'The Dispossessed', 'A019', 'C005', 1974, 6800),
('B039', 'Neuromancer', 'A020', 'C005', 1984, 7500),
('B040', 'Count Zero', 'A020', 'C005', 1986, 7200),
('B041', 'The Book Thief', 'A021', 'C006', 2005, 7000),
('B042', 'Bridge of Clay', 'A021', 'C006', 2018, 6800),
('B043', 'Half of a Yellow Sun', 'A022', 'C006', 2006, 7500),
('B044', 'Americanah', 'A022', 'C006', 2013, 8000),
('B045', 'The Pillars of the Earth', 'A023', 'C006', 1989, 8500),
('B046', 'World Without End', 'A023', 'C006', 2007, 8000),
('B047', 'The Kite Runner', 'A024', 'C006', 2003, 6500),
('B048', 'A Thousand Splendid Suns', 'A024', 'C006', 2007, 7000),
('B049', 'A Brief History of Time', 'A025', 'C007', 1988, 7500),
('B050', 'The Universe in a Nutshell', 'A025', 'C007', 2001, 8000),
('B051', 'Sapiens', 'A026', 'C007', 2011, 9000),
('B052', 'Homo Deus', 'A026', 'C007', 2015, 8500),
('B053', 'The 7 Habits of Highly Effective People', 'A027', 'C007', 1989, 7500),
('B054', 'First Things First', 'A027', 'C007', 1994, 7000),
('B055', 'A Short History of Nearly Everything', 'A028', 'C007', 2003, 8000),
('B056', 'The Body: A Guide for Occupants', 'A028', 'C007', 2019, 8500),
('B057', 'Long Walk to Freedom', 'A029', 'C008', 1994, 8500),
('B058', 'Conversations with Myself', 'A029', 'C008', 2010, 7500),
('B059', 'I Know Why the Caged Bird Sings', 'A030', 'C008', 1969, 6500),
('B060', 'Gather Together in My Name', 'A030', 'C008', 1974, 6000),
('B061', 'The Diary of a Young Girl', 'A031', 'C008', 1947, 5000),
('B062', 'Tales from the Secret Annex', 'A031', 'C008', 1949, 4800),
('B063', 'The Glass Castle', 'A032', 'C008', 2005, 7000),
('B064', 'Half Broke Horses', 'A032', 'C008', 2009, 6800),
('B065', 'How to Win Friends and Influence People', 'A033', 'C009', 1936, 6000),
('B066', 'How to Stop Worrying and Start Living', 'A033', 'C009', 1948, 5800),
('B067', 'Atomic Habits', 'A034', 'C009', 2018, 9000),
('B068', 'The Power of Habit', 'A035', 'C009', 2012, 8000),
('B069', 'Mindset', 'A036', 'C009', 2006, 7500),
('B070', 'Grit', 'A036', 'C009', 2016, 7000),
('B071', 'Matilda', 'A037', 'C010', 1988, 5500),
('B072', 'Charlie and the Chocolate Factory', 'A037', 'C010', 1964, 6000),
('B073', 'Charlotte''s Web', 'A038', 'C010', 1952, 5000),
('B074', 'Stuart Little', 'A038', 'C010', 1945, 4800),
('B075', 'The Very Hungry Caterpillar', 'A039', 'C010', 1969, 4500),
('B076', 'The Very Busy Spider', 'A039', 'C010', 1984, 4200),
('B077', 'The Cat in the Hat', 'A040', 'C010', 1957, 5000),
('B078', 'Green Eggs and Ham', 'A040', 'C010', 1960, 4800);

INSERT INTO inventory(inventoryID, bookID, stock_quantity, reorder_level, warehouse_location, last_restocked)
VALUES
('I001', 'B001', 45, 10, 'Lagos', '2026-10-15'),
('I002', 'B002', 32, 10, 'Abuja', '2026-10-18'),
('I003', 'B003', 18, 8, 'Lagos', '2026-10-20'),
('I004', 'B004', 25, 10, 'Ibadan', '2026-10-12'),
('I005', 'B005', 60, 15, 'Lagos', '2026-10-25'),
('I006', 'B006', 14, 8, 'Abuja', '2026-10-19'),
('I007', 'B007', 28, 10, 'Lagos', '2026-10-21'),
('I008', 'B008', 9, 10, 'Ibadan', '2026-10-10'),
('I009', 'B009', 40, 12, 'Lagos', '2026-10-22'),
('I010', 'B010', 22, 10, 'Abuja', '2026-10-17'),
('I011', 'B011', 35, 12, 'Lagos', '2026-10-23'),
('I012', 'B012', 16, 10, 'Ibadan', '2026-10-14'),
('I013', 'B013', 50, 15, 'Lagos', '2026-10-24'),
('I014', 'B014', 30, 10, 'Abuja', '2026-10-18'),
('I015', 'B015', 12, 8, 'Lagos', '2026-10-16'),
('I016', 'B016', 19, 10, 'Ibadan', '2026-10-20'),
('I017', 'B017', 42, 12, 'Lagos', '2026-10-21'),
('I018', 'B018', 8, 10, 'Abuja', '2026-10-11'),
('I019', 'B019', 26, 10, 'Lagos', '2026-10-19'),
('I020', 'B020', 33, 12, 'Ibadan', '2026-10-22'),
('I021', 'B021', 17, 8, 'Lagos', '2026-10-15'),
('I022', 'B022', 29, 10, 'Abuja', '2026-10-20'),
('I023', 'B023', 38, 12, 'Lagos', '2026-10-23'),
('I024', 'B024', 11, 8, 'Ibadan', '2026-10-17'),
('I025', 'B025', 44, 12, 'Lagos', '2026-10-24'),
('I026', 'B026', 21, 10, 'Abuja', '2026-10-18'),
('I027', 'B027', 15, 8, 'Lagos', '2026-10-20'),
('I028', 'B028', 27, 10, 'Ibadan', '2026-10-16'),
('I029', 'B029', 55, 15, 'Lagos', '2026-10-25'),
('I030', 'B030', 31, 10, 'Abuja', '2026-10-21'),
('I031', 'B031', 18, 8, 'Lagos', '2026-10-19'),
('I032', 'B032', 24, 10, 'Ibadan', '2026-10-22'),
('I033', 'B033', 36, 12, 'Lagos', '2026-10-23'),
('I034', 'B034', 20, 10, 'Abuja', '2026-10-18'),
('I035', 'B035', 41, 12, 'Lagos', '2026-10-24'),
('I036', 'B036', 13, 8, 'Ibadan', '2026-10-15'),
('I037', 'B037', 29, 10, 'Lagos', '2026-10-20'),
('I038', 'B038', 7, 10, 'Abuja', '2026-10-12'),
('I039', 'B039', 23, 10, 'Lagos', '2026-10-21'),
('I040', 'B040', 34, 12, 'Ibadan', '2026-10-23'),
('I041', 'B041', 45, 12, 'Lagos', '2026-10-24'),
('I042', 'B042', 19, 8, 'Abuja', '2026-10-17'),
('I043', 'B043', 28, 10, 'Lagos', '2026-10-22'),
('I044', 'B044', 37, 12, 'Ibadan', '2026-10-25'),
('I045', 'B045', 16, 8, 'Lagos', '2026-10-19'),
('I046', 'B046', 26, 10, 'Abuja', '2026-10-21'),
('I047', 'B047', 39, 12, 'Lagos', '2026-10-23'),
('I048', 'B048', 22, 10, 'Ibadan', '2026-10-18'),
('I049', 'B049', 31, 10, 'Lagos', '2026-10-24'),
('I050', 'B050', 14, 8, 'Abuja', '2026-10-20'),
('I051', 'B051', 20, 10, 'Lagos', '2026-10-22'),
('I052', 'B052', 35, 12, 'Ibadan', '2026-10-25'),
('I053', 'B053', 43, 12, 'Lagos', '2026-10-23'),
('I054', 'B054', 17, 8, 'Abuja', '2026-10-19'),
('I055', 'B055', 25, 10, 'Lagos', '2026-10-21'),
('I056', 'B056', 30, 10, 'Ibadan', '2026-10-24'),
('I057', 'B057', 18, 8, 'Lagos', '2026-10-22'),
('I058', 'B058', 27, 10, 'Abuja', '2026-10-20'),
('I059', 'B059', 33, 12, 'Lagos', '2026-10-23'),
('I060', 'B060', 12, 8, 'Ibadan', '2026-10-17'),
('I061', 'B061', 48, 15, 'Lagos', '2026-10-25'),
('I062', 'B062', 21, 10, 'Abuja', '2026-10-18'),
('I063', 'B063', 29, 10, 'Lagos', '2026-10-22'),
('I064', 'B064', 15, 8, 'Ibadan', '2026-10-19'),
('I065', 'B065', 38, 12, 'Lagos', '2026-10-24'),
('I066', 'B066', 24, 10, 'Abuja', '2026-10-20'),
('I067', 'B067', 52, 15, 'Lagos', '2026-10-25'),
('I068', 'B068', 34, 12, 'Ibadan', '2026-10-23'),
('I069', 'B069', 19, 8, 'Lagos', '2026-10-21'),
('I070', 'B070', 27, 10, 'Abuja', '2026-10-22'),
('I071', 'B071', 60, 15, 'Lagos', '2026-10-25'),
('I072', 'B072', 45, 12, 'Abuja', '2026-10-24'),
('I073', 'B073', 38, 12, 'Lagos', '2026-10-23'),
('I074', 'B074', 26, 10, 'Ibadan', '2026-10-20'),
('I075', 'B075', 55, 15, 'Lagos', '2026-10-25'),
('I076', 'B076', 42, 12, 'Abuja', '2026-10-22'),
('I077', 'B077', 31, 10, 'Lagos', '2026-10-21'),
('I078', 'B078', 36, 12, 'Ibadan', '2026-10-24');

INSERT INTO customers(customerID, first_name, last_name, gender, email, city, country, registration_date
)
VALUES
('CU001', 'David', 'Okafor', 'Male', 'david.okafor@example.com', 'Lagos', 'Nigeria', '2026-01-10'),
('CU002', 'Grace', 'Adeyemi', 'Female', 'grace.adeyemi@example.com', 'Abuja', 'Nigeria', '2026-01-15'),
('CU003', 'Michael', 'Bello', 'Male', 'michael.bello@example.com', 'Ibadan', 'Nigeria', '2026-02-03'),
('CU004', 'Esther', 'Johnson', 'Female', 'esther.johnson@example.com', 'Lagos', 'Nigeria', '2026-02-12'),
('CU005', 'Samuel', 'Eze', 'Male', 'samuel.eze@example.com', 'Enugu', 'Nigeria', '2026-02-20'),
('CU006', 'Deborah', 'James', 'Female', 'deb.james@example.com', 'Port Harcourt', 'Nigeria', '2026-03-01'),
('CU007', 'Daniel', 'Musa', 'Male', 'daniel.musa@example.com', 'Kaduna', 'Nigeria', '2026-03-08'),
('CU008', 'Faith', 'Obi', 'Female', 'faith.obi@example.com', 'Lagos', 'Nigeria', '2026-03-15'),
('CU009', 'Peter', 'Abiola', 'Male', 'peter.abiola@example.com', 'Abeokuta', 'Nigeria', '2026-03-22'),
('CU010', 'Ruth', 'Okeke', 'Female', 'ruth.okeke@example.com', 'Onitsha', 'Nigeria', '2026-04-02'),
('CU011', 'Joseph', 'Lawal', 'Male', 'joseph.lawal@example.com', 'Lagos', 'Nigeria', '2026-04-10'),
('CU012', 'Mary', 'Garba', 'Female', 'mary.garba@example.com', 'Abuja', 'Nigeria', '2026-04-17'),
('CU013', 'Emmanuel', 'Chukwu', 'Male', 'emmanuel.chukwu@example.com', 'Enugu', 'Nigeria', '2026-04-25'),
('CU014', 'Precious', 'Daniels', 'Female', 'precious.daniels@example.com', 'Port Harcourt', 'Nigeria', '2026-05-03'),
('CU015', 'Isaac', 'Adams', 'Male', 'isaac.adams@example.com', 'Lagos', 'Nigeria', '2026-05-12'),
('CU016', 'Joy', 'Emeka', 'Female', 'joy.emeka@example.com', 'Owerri', 'Nigeria', '2026-05-20'),
('CU017', 'Victor', 'Ahmed', 'Male', 'victor.ahmed@example.com', 'Kano', 'Nigeria', '2026-06-01'),
('CU018', 'Rebecca', 'Sunday', 'Female', 'rebecca.sunday@example.com', 'Lagos', 'Nigeria', '2026-06-08'),
('CU019', 'Anthony', 'Orji', 'Male', 'anthony.orji@example.com', 'Abuja', 'Nigeria', '2026-06-15'),
('CU020', 'Elizabeth', 'Peter', 'Female', 'elizabeth.peter@example.com', 'Ibadan', 'Nigeria', '2026-06-22'),
('CU021', 'Frank', 'Olawale', 'Male', 'frank.olawale@example.com', 'Lagos', 'Nigeria', '2026-07-01'),
('CU022', 'Jennifer', 'Ekene', 'Female', 'jennifer.ekene@example.com', 'Awka', 'Nigeria', '2026-07-09'),
('CU023', 'Paul', 'Ibrahim', 'Male', 'paul.ibrahim@example.com', 'Kaduna', 'Nigeria', '2026-07-17'),
('CU024', 'Gloria', 'Nwosu', 'Female', 'gloria.nwosu@example.com', 'Enugu', 'Nigeria', '2026-07-25'),
('CU025', 'Andrew', 'Salami', 'Male', 'andrew.salami@example.com', 'Lagos', 'Nigeria', '2026-08-02'),
('CU026', 'Victoria', 'Okon', 'Female', 'victoria.okon@example.com', 'Uyo', 'Nigeria', '2026-08-10'),
('CU027', 'Stephen', 'Aliyu', 'Male', 'stephen.aliyu@example.com', 'Abuja', 'Nigeria', '2026-08-18'),
('CU028', 'Patience', 'Obasi', 'Female', 'patience.obasi@example.com', 'Lagos', 'Nigeria', '2026-08-26'),
('CU029', 'Benjamin', 'Ojo', 'Male', 'benjamin.ojo@example.com', 'Abeokuta', 'Nigeria', '2026-09-03'),
('CU030', 'Comfort', 'Danladi', 'Female', 'comfort.danladi@example.com', 'Kano', 'Nigeria', '2026-09-11'),
('CU031', 'Christopher', 'Ekanem', 'Male', 'chris.ekanem@example.com', 'Calabar', 'Nigeria', '2026-09-19'),
('CU032', 'Janet', 'Olumide', 'Female', 'janet.olumide@example.com', 'Lagos', 'Nigeria', '2026-09-27'),
('CU033', 'Matthew', 'Ogbonna', 'Male', 'matthew.ogbonna@example.com', 'Abuja', 'Nigeria', '2026-10-05'),
('CU034', 'Florence', 'Adeola', 'Female', 'florence.adeola@example.com', 'Ibadan', 'Nigeria', '2026-10-12'),
('CU035', 'Richard', 'Etim', 'Male', 'richard.etim@example.com', 'Port Harcourt', 'Nigeria', '2026-10-20'),
('CU036', 'Abigail', 'Onyeka', 'Female', 'abigail.onyeka@example.com', 'Lagos', 'Nigeria', '2026-10-25'),
('CU037', 'Henry', 'Bassey', 'Male', 'henry.bassey@example.com', 'Uyo', 'Nigeria', '2026-10-28'),
('CU038', 'Stella', 'Chinwe', 'Female', 'stella.chinwe@example.com', 'Enugu', 'Nigeria', '2026-10-29'),
('CU039', 'George', 'Ajayi', 'Male', 'george.ajayi@example.com', 'Lagos', 'Nigeria', '2026-10-30'),
('CU040', 'Amara', 'Nkem', 'Female', 'amara.nkem@example.com', 'Owerri', 'Nigeria', '2026-10-31');

INSERT INTO sales(saleID, customerID, sale_date, amount, sales_channel, order_status)
VALUES
('S001', 'CU001', '2026-01-15', 14500, 'Online', 'Completed'),
('S002', 'CU002', '2026-01-20', 8500, 'Physical Store', 'Completed'),
('S003', 'CU003', '2026-02-05', 12000, 'Online', 'Completed'),
('S004', 'CU004', '2026-02-14', 18000, 'Physical Store', 'Completed'),
('S005', 'CU005', '2026-02-22', 9500, 'Online', 'Completed'),
('S006', 'CU006', '2026-03-03', 15000, 'Physical Store', 'Completed'),
('S007', 'CU007', '2026-03-10', 7000, 'Online', 'Completed'),
('S008', 'CU008', '2026-03-18', 22000, 'Online', 'Completed'),
('S009', 'CU009', '2026-03-25', 11000, 'Physical Store', 'Completed'),
('S010', 'CU010', '2026-04-05', 16500, 'Online', 'Completed'),
('S011', 'CU011', '2026-04-12', 12500, 'Physical Store', 'Completed'),
('S012', 'CU012', '2026-04-20', 19000, 'Online', 'Completed'),
('S013', 'CU013', '2026-04-28', 8000, 'Physical Store', 'Completed'),
('S014', 'CU014', '2026-05-06', 14000, 'Online', 'Completed'),
('S015', 'CU015', '2026-05-15', 21000, 'Physical Store', 'Completed'),
('S016', 'CU016', '2026-05-23', 9500, 'Online', 'Completed'),
('S017', 'CU017', '2026-06-04', 17500, 'Physical Store', 'Completed'),
('S018', 'CU018', '2026-06-11', 13000, 'Online', 'Completed'),
('S019', 'CU019', '2026-06-18', 24000, 'Online', 'Completed'),
('S020', 'CU020', '2026-06-25', 10500, 'Physical Store', 'Completed'),
('S021', 'CU021', '2026-07-04', 15500, 'Online', 'Completed'),
('S022', 'CU022', '2026-07-12', 9000, 'Physical Store', 'Completed'),
('S023', 'CU023', '2026-07-20', 20000, 'Online', 'Completed'),
('S024', 'CU024', '2026-07-28', 11500, 'Physical Store', 'Completed'),
('S025', 'CU025', '2026-08-05', 18000, 'Online', 'Completed'),
('S026', 'CU026', '2026-08-13', 12500, 'Physical Store', 'Completed'),
('S027', 'CU027', '2026-08-21', 22500, 'Online', 'Completed'),
('S028', 'CU028', '2026-08-29', 10000, 'Physical Store', 'Completed'),
('S029', 'CU029', '2026-09-06', 16000, 'Online', 'Completed'),
('S030', 'CU030', '2026-09-14', 8500, 'Physical Store', 'Completed'),
('S031', 'CU031', '2026-09-22', 19500, 'Online', 'Completed'),
('S032', 'CU032', '2026-09-30', 13500, 'Physical Store', 'Completed'),
('S033', 'CU033', '2026-10-08', 20500, 'Online', 'Completed'),
('S034', 'CU034', '2026-10-15', 11000, 'Physical Store', 'Completed'),
('S035', 'CU035', '2026-10-22', 17000, 'Online', 'Completed'),
('S036', 'CU036', '2026-10-27', 26000, 'Physical Store', 'Completed'),
('S037', 'CU037', '2026-10-29', 7500, 'Online', 'Completed'),
('S038', 'CU038', '2026-10-30', 14500, 'Physical Store', 'Completed'),
('S039', 'CU039', '2026-10-31', 12000, 'Online', 'Completed'),
('S040', 'CU040', '2026-11-01', 18500, 'Physical Store', 'Completed'),
('S041', 'CU001', '2026-03-12', 9500, 'Online', 'Completed'),
('S042', 'CU002', '2026-05-19', 12000, 'Physical Store', 'Completed'),
('S043', 'CU003', '2026-07-15', 16000, 'Online', 'Completed'),
('S044', 'CU004', '2026-09-10', 8500, 'Physical Store', 'Completed'),
('S045', 'CU005', '2026-10-12', 14000, 'Online', 'Completed'),
('S046', 'CU006', '2026-10-18', 10000, 'Physical Store', 'Pending'),
('S047', 'CU007', '2026-10-24', 7500, 'Online', 'Cancelled'),
('S048', 'CU008', '2026-10-26', 22000, 'Online', 'Completed'),
('S049', 'CU009', '2026-10-28', 9000, 'Physical Store', 'Pending'),
('S050', 'CU010', '2026-10-31', 15500, 'Online', 'Completed');

INSERT INTO  orders(transactionID, saleID, bookID, quantity, unit_price, discount, payment_method, payment_status)
VALUES
('T001', 'S001', 'B005', 1, 5500, 0, 'Bank Transfer', 'Paid'),
('T002', 'S001', 'B001', 2, 4500, 0, 'Bank Transfer', 'Paid'),
('T003', 'S002', 'B003', 1, 5000, 0, 'Card', 'Paid'),
('T004', 'S002', 'B002', 1, 4200, 700, 'Card', 'Paid'),
('T005', 'S003', 'B007', 2, 6000, 0, 'Cash', 'Paid'),
('T006', 'S004', 'B009', 1, 6500, 0, 'Card', 'Paid'),
('T007', 'S004', 'B010', 1, 7500, 0, 'Card', 'Paid'),
('T008', 'S005', 'B013', 1, 6000, 0, 'Bank Transfer', 'Paid'),
('T009', 'S005', 'B014', 1, 5800, 2300, 'Bank Transfer', 'Paid'),
('T010', 'S006', 'B017', 2, 5000, 0, 'Cash', 'Paid'),
('T011', 'S007', 'B019', 1, 4800, 0, 'Card', 'Paid'),
('T012', 'S008', 'B021', 2, 7000, 0, 'Bank Transfer', 'Paid'),
('T013', 'S008', 'B022', 1, 6800, 600, 'Bank Transfer', 'Paid'),
('T014', 'S009', 'B023', 1, 6500, 0, 'Cash', 'Paid'),
('T015', 'S009', 'B024', 1, 6200, 1700, 'Cash', 'Paid'),
('T016', 'S010', 'B025', 2, 5000, 0, 'Card', 'Paid'),
('T017', 'S011', 'B027', 1, 7500, 0, 'Cash', 'Paid'),
('T018', 'S011', 'B028', 1, 7200, 2200, 'Cash', 'Paid'),
('T019', 'S012', 'B029', 2, 6000, 0, 'Bank Transfer', 'Paid'),
('T020', 'S012', 'B030', 1, 5500, 500, 'Bank Transfer', 'Paid'),
('T021', 'S013', 'B031', 1, 6500, 0, 'Card', 'Paid'),
('T022', 'S014', 'B033', 1, 8000, 0, 'Cash', 'Paid'),
('T023', 'S014', 'B034', 1, 7500, 1500, 'Cash', 'Paid'),
('T024', 'S015', 'B035', 2, 6500, 0, 'Card', 'Paid'),
('T025', 'S016', 'B037', 1, 7000, 0, 'Bank Transfer', 'Paid'),
('T026', 'S016', 'B038', 1, 6800, 4300, 'Bank Transfer', 'Paid'),
('T027', 'S017', 'B039', 1, 7500, 0, 'Cash', 'Paid'),
('T028', 'S017', 'B040', 1, 7200, 0, 'Cash', 'Paid'),
('T029', 'S018', 'B041', 1, 7000, 0, 'Card', 'Paid'),
('T030', 'S018', 'B042', 1, 6800, 800, 'Card', 'Paid'),
('T031', 'S019', 'B043', 2, 7500, 0, 'Bank Transfer', 'Paid'),
('T032', 'S019', 'B044', 1, 8000, 0, 'Bank Transfer', 'Paid'),
('T033', 'S020', 'B045', 1, 8500, 0, 'Cash', 'Paid'),
('T034', 'S020', 'B046', 1, 8000, 6000, 'Cash', 'Paid'),
('T035', 'S021', 'B047', 1, 6500, 0, 'Card', 'Paid'),
('T036', 'S021', 'B048', 1, 7000, 0, 'Card', 'Paid'),
('T037', 'S022', 'B049', 1, 7500, 0, 'Bank Transfer', 'Paid'),
('T038', 'S023', 'B051', 2, 9000, 0, 'Card', 'Paid'),
('T039', 'S023', 'B052', 1, 8500, 6500, 'Card', 'Paid'),
('T040', 'S024', 'B053', 1, 7500, 0, 'Cash', 'Paid'),
('T041', 'S024', 'B054', 1, 7000, 3000, 'Cash', 'Paid'),
('T042', 'S025', 'B055', 1, 8000, 0, 'Bank Transfer', 'Paid'),
('T043', 'S025', 'B056', 1, 8500, 0, 'Bank Transfer', 'Paid'),
('T044', 'S026', 'B057', 1, 8500, 0, 'Card', 'Paid'),
('T045', 'S026', 'B058', 1, 7500, 3500, 'Card', 'Paid'),
('T046', 'S027', 'B059', 2, 6500, 0, 'Cash', 'Paid'),
('T047', 'S027', 'B060', 1, 6000, 0, 'Cash', 'Paid'),
('T048', 'S028', 'B061', 2, 5000, 0, 'Bank Transfer', 'Paid'),
('T049', 'S029', 'B063', 1, 7000, 0, 'Card', 'Paid'),
('T050', 'S029', 'B064', 1, 6800, 7800, 'Card', 'Paid'),
('T051', 'S030', 'B065', 1, 6000, 0, 'Cash', 'Paid'),
('T052', 'S031', 'B067', 2, 9000, 0, 'Bank Transfer', 'Paid'),
('T053', 'S031', 'B068', 1, 8000, 6500, 'Bank Transfer', 'Paid'),
('T054', 'S032', 'B069', 1, 7500, 0, 'Card', 'Paid'),
('T055', 'S032', 'B070', 1, 7000, 1000, 'Card', 'Paid'),
('T056', 'S033', 'B071', 2, 5500, 0, 'Cash', 'Paid'),
('T057', 'S033', 'B072', 1, 6000, 500, 'Cash', 'Paid'),
('T058', 'S034', 'B073', 1, 5000, 0, 'Bank Transfer', 'Paid'),
('T059', 'S034', 'B074', 1, 4800, 0, 'Bank Transfer', 'Paid'),
('T060', 'S035', 'B075', 2, 4500, 0, 'Card', 'Paid'),
('T061', 'S035', 'B076', 1, 4200, 1000, 'Card', 'Paid'),
('T062', 'S036', 'B077', 2, 5000, 0, 'Cash', 'Paid'),
('T063', 'S036', 'B078', 2, 4800, 0, 'Cash', 'Paid'),
('T064', 'S037', 'B001', 1, 4500, 0, 'Bank Transfer', 'Paid'),
('T065', 'S038', 'B005', 1, 5500, 0, 'Card', 'Paid'),
('T066', 'S038', 'B009', 1, 6500, 0, 'Card', 'Paid'),
('T067', 'S039', 'B017', 1, 5000, 0, 'Cash', 'Paid'),
('T068', 'S039', 'B029', 1, 6000, 0, 'Cash', 'Paid'),
('T069', 'S040', 'B041', 1, 7000, 0, 'Bank Transfer', 'Paid'),
('T070', 'S040', 'B049', 1, 7500, 0, 'Bank Transfer', 'Paid'),
('T071', 'S041', 'B003', 1, 5000, 500, 'Card', 'Paid'),
('T072', 'S041', 'B004', 1, 4800, 0, 'Card', 'Paid'),
('T073', 'S042', 'B007', 1, 6000, 0, 'Cash', 'Paid'),
('T074', 'S042', 'B008', 1, 5500, 0, 'Cash', 'Paid'),
('T075', 'S043', 'B011', 1, 8500, 0, 'Bank Transfer', 'Paid'),
('T076', 'S043', 'B012', 1, 8000, 500, 'Bank Transfer', 'Paid'),
('T077', 'S044', 'B015', 1, 7500, 0, 'Card', 'Paid'),
('T078', 'S045', 'B018', 1, 5500, 0, 'Cash', 'Paid'),
('T079', 'S046', 'B020', 1, 4500, 0, 'Bank Transfer', 'Unpaid'),
('T080', 'S046', 'B026', 1, 4800, 0, 'Bank Transfer', 'Unpaid'),
('T081', 'S047', 'B030', 1, 5500, 0, 'Card', 'Unpaid'),
('T082', 'S048', 'B032', 2, 6200, 0, 'Card', 'Paid'),
('T083', 'S048', 'B034', 1, 7500, 0, 'Card', 'Paid'),
('T084', 'S049', 'B036', 1, 6000, 0, 'Cash', 'Unpaid'),
('T085', 'S050', 'B038', 1, 6800, 0, 'Bank Transfer', 'Paid'),
('T086', 'S050', 'B040', 1, 7200, 0, 'Bank Transfer', 'Paid');

select * from authors;
select * from categories;
select * from books;
select * from inventory;
select * from customers;
select * from sales;
select * from orders;

select book_title as title,
        author_name as author,
        category_name as category,
        unit_price as price,  
        stock_quantity as stock_quantity
        from categories
        inner join books
        on categories.categoryID = books.categoryID
        inner join authors
        on books.authorID = authors.authorID
        inner join inventory
        on books.bookID = inventory.bookID
        inner join orders
        on books.bookID = orders.bookID;
       
select book_title as title
       from books
       where categoryID = 'C010';

select sale_date as date, 
    CONCAT(first_name,' ',last_name) as customer_name,
    amount as total_amount
    from sales
    inner join customers
    on sales.customerID = customers.customerID;

select saleID, 
    book_title as item_sold
    from orders
    inner join books
    on orders.bookID = books.bookID;

select sale_date as date,
    sum(quantity) as total_quantity_sold
    from sales
    inner join orders
    on sales.saleID = orders.saleID
    group by sale_date;

 select book_title as book,
    sum(quantity) as quantity_sold
    from books
    inner join orders
    on books.bookID = orders.bookID
    group by book_title
    order by quantity_sold DESC
    limit 4;

select concat(first_name, ' ', last_name) as customer_name,
       sum(quantity) as purchase
       from sales
       inner join orders
       on sales.saleID = orders.saleID
       inner join customers
       on sales.customerID = customers.customerID
       where quantity > 1
       group by customer_name;
        
select book_title as title,
       stock_quantity - sum(quantity) as stock_level 
       from inventory
       inner join orders
       on inventory.bookID = orders.bookID
       inner join books
       on orders.bookID = books.bookID
       group by inventoryID;
 
select author_name as author,
       book_title as title
       from authors
       inner join books
       on authors.authorID = books.authorID;