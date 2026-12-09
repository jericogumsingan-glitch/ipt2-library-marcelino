CREATE DATABASE IF NOT EXISTS ipt2;
USE ipt2;
DROP TABLE IF EXISTS books;
CREATE TABLE books(isbn VARCHAR(30) PRIMARY KEY,title VARCHAR(255) NOT NULL,author VARCHAR(255) NOT NULL,year INT NOT NULL,copies INT NOT NULL,available TINYINT(1) NOT NULL,subtitle VARCHAR(255) NULL,genres VARCHAR(255) NOT NULL,floor INT NOT NULL,section VARCHAR(100) NOT NULL);
INSERT INTO books VALUES
('978-971-0000-01','Noli Me Tangere','Jose Rizal',1887,5,1,'A novel about Philippine society','Classic,Historical',2,'Filipiniana'),
('978-971-0000-02','El Filibusterismo','Jose Rizal',1891,4,1,'The sequel to Noli Me Tangere','Classic,Historical',2,'Filipiniana'),
('978-971-0000-03','Florante at Laura','Francisco Balagtas',1838,4,1,NULL,'Poetry,Classic',2,'Filipiniana'),
('978-971-0000-04','Ibong Adarna','Anonymous',1800,3,0,'A Filipino metrical romance','Fantasy,Poetry',1,'Filipiniana'),
('978-971-0000-05','The Little Prince','Antoine de Saint-Exupery',1943,6,1,'A story about friendship','Fantasy,Classic',1,'Fiction'),
('978-971-0000-06','Harry Potter and the Sorcerer''s Stone','J.K. Rowling',1997,2,0,NULL,'Fantasy',1,'Fiction'),
('978-971-0000-07','Mga Ibong Mandaragit','Amado V. Hernandez',1969,3,1,'A Filipino social novel','Classic,Historical',2,'Filipiniana'),
('978-971-0000-08','Selected Poems','Jose Garcia Villa',1958,2,1,NULL,'Poetry',3,'Literature');
