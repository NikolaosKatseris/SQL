DROP database IF EXISTS staffevaluation;
create database staffevaluation;
show databases;
use staffevaluation;



CREATE TABLE company(
AFM char(9),
DOY varchar(15),
name varchar(35),
phone bigint(16),
street varchar(15),
num tinyint(4),
city varchar(15),
country varchar(15),
PRIMARY KEY(AFM)
);


insert into company (AFM, DOY, name, phone, street, num, city, country) values 
('023453344', 'C Patras', 'EXPENDITURE Ltd', 2610256321, 'Maizonos', 123, 'Patra', 'Greece'), 
('023451232', 'A Patras', 'Typology Ltd', 2610231452, 'Korinthou', 56, 'Patra', 'Greece'),
('123432211', 'A Geraka', 'SoftSol A.E.', 2103452133, 'Ahepa', 44, 'Athina', 'Greece'), 
('561234561', 'GS 35321 L', 'InCodeWeTrust', 1242345612, 'Oxford', 12, 'London', 'United Kingdom'), 
('23122345', 'SF 1234 BG', 'SocialSc', 3200123451, 'General Sklevi', 35, 'Sofia', 'Bulgaria');

CREATE TABLE antikeim(
title varchar(36),
descr tinytext,
belongs_to varchar(36),
PRIMARY KEY(title),
CONSTRAINT ANTIKEIMENO  FOREIGN KEY (belongs_to) REFERENCES antikeim(title) ON DELETE CASCADE ON UPDATE CASCADE
);
insert into antikeim (title, descr, belongs_to) values 
('Computer Science', 'Root element, no more general antikeim',NULL),
('Databases', 'Level one element, child of Computer Science', 'Computer Science'),
('AI', 'Level one element, child of Computer Science', 'Computer Science'),
('Algorithms', 'Level one element, child of Computer Science', 'Computer Science'),
('Networking', 'Level one element, child of Computer Science', 'Computer Science'),
('Graphics', 'Level one element, child of Computer Science', 'Computer Science'),
('2D', 'Level two element, child of Graphics', 'Graphics'),
('3D', 'Level two element, child of Graphics', 'Graphics'),
('Animation', 'Level two element, child of Graphics', 'Graphics'),
('Programming', 'Level one element, child of Computer Science', 'Computer Science'),
('Web Programming', 'Level two element, child of Programming', 'Programming'),
('Mobile Apps', 'Level two element, child of Programming', 'Programming'),
('Relational DBs', 'Level two element, child of Databases', 'Databases'),
('Object-Oriented DBs', 'Level two element, child of Databases', 'Databases'),
('NoSQL DBs', 'Level two element, child of Databases', 'Databases'),
('Robotics', 'Level two element, child of AI', 'AI'),
('NLP', 'Level two element, child of AI', 'AI'),
('Information Retieval', 'Level three element, child of NLP', 'NLP'),
('Language analysis', ' Level three element, child of NLP', 'NLP'),
('Data structures', 'Level two element, child of Algorithms', 'Algorithms'),
('Complexity and Efficiency', 'Level two element, child of Algorithms', 'Algorithms'),
('Network setup and maintainance', 'Level two element, child of Networking', 'Networking'),
('Device connectivity', 'Level two element, child of Networking', 'Networking');

CREATE TABLE user(
username varchar(12)  NOT NULL,
password varchar(10) ,
name     varchar(25) NOT NULL,
surname  varchar(35) NOT NULL,
reg_date datetime,
email    varchar(30),
PRIMARY KEY(username)
);
/* add admin */
insert into user (username, password, name, surname, reg_date, email) values 
('adaham', 'GjmFtV7rb', 'Angelo', 'Hamel', '2017-08-10 20:52:49', 'ahamel0@google.nl');
/* add managers */
insert into user (username, password, name, surname, reg_date, email) values 
('Kamperis', 'QM4FObJPA', 'Nikolaos', 'Katseris', '2017-01-01 00:00:01', 'up1070921@upnet.gr'),
('Petgedekakis', '123456789', 'Petros', 'Gedekakis', '2017-01-01 00:00:02', 'up1067443@upnet.gr'), 
('npeake0', 'CbCc8sRvn', 'Nerty', 'Peake', '2019-02-22 20:29:48', 'npeake0@qq.com'),
('hmcgilvray1', 'SVJwHE', 'Hedda', 'McGilvray', '2018-11-23 01:46:55', 'hmcgilvray1@cpanel.net'),
('mswaton2', 'Gtm233v', 'Maryellen', 'Swaton', '2017-03-17 21:35:44', 'mswaton2@cisco.com');

/* add evaluators */
insert into user  (username, password, name, surname, reg_date, email) values 
('msmith', 'we3wd', 'Mike', 'Smith', '2017-06-23 13:12:34', 'smithm@unigram.com'),
('varcon82', 'gotop@s$', 'Nick', 'Varcon', '2018-12-03 18:12:39', 'varcni@incode.com'),
('bettyg', 'jUn38@', 'Betty', 'Georgiou', '2017-04-12 12:23:10', 'georb@softsol.gr'),
('papad', 'pdfr45t', 'Kostas', 'Papadatos', '2018-11-17 23:10:08', 'georb@softsol.gr'),
('n_tri', 'grt12wX', 'Nikol', 'Triantou', '2018-03-08 20:10:20', 'triantou@typology.gr'),
('Giankost', 'jUn38@', 'Giannis', 'Kostoglou', '2018-02-23 11:08:15', 'kostog@typology.gr'),
('pavkie', 'julie79', 'Pavel', 'Skiev', '2017-03-25 11:23:45', 'pskiev@social-sc.bg');

/* add employees */
insert into user  (username, password, name, surname, reg_date, email) values 
('cleogeo', 'upL34r', 'Cleomenis', 'Georgiadis', '2018-02-13 12:23:34', 'cleom17@gmail.com'),
('zazahir23', 'zoolhger', 'Ahmet', 'Mobasher-Hirs', '2017-05-11 14:08:23', 'ahmetTech@yahoo.com'),
('lionarF', 'erg2378', 'Freddy', 'Lionar', '2018-10-07 20:09:10', 'Lionarfre@ezra.co.uk'),
('liagourma', 'sionpass', 'Maria', 'Liagkoumi', '2018-05-22 17:03:01', 'mliagkr@gmail.com'),
('mnikol', 'm@n0lis', 'Manolis', 'Nikopoloulos', '2017-11-08 21:07:12', 'nikolp@gmail.com'),
('abrown', 'w1lcoxon', 'Andrew', 'McBrown', '2018-01-27 16:02:56', 'andrewbr@yahoo.com');


create table manager(
username varchar(12) NOT NULL, 
exp_years tinyint(4),
firm char(9),
PRIMARY KEY (username),
CONSTRAINT MAN_USER
FOREIGN KEY (username) REFERENCES user(username)
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT MAN_COMPANY 
FOREIGN KEY (firm) REFERENCES company(AFM)
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into manager (username,exp_years,firm) values 
('Kamperis',  8, '023453344'),
('Petgedekakis',7, '023451232'),
('npeake0',11,'123432211'),
('hmcgilvray1',6,'561234561'),
('mswaton2',9,'23122345');


CREATE TABLE evaluator(
username varchar(12), 
exp_years tinyint(4),
firm char(9),
primary key(username),
CONSTRAINT EV_USER 
FOREIGN KEY (username) REFERENCES user(username)
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT EV_COMPANY
FOREIGN KEY (firm) REFERENCES company(AFM)
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into evaluator (username,exp_years,firm) values  
('msmith', 4, '023451232'),
('varcon82', 2 , '561234561'),
('bettyg', 6, '123432211'),
('papad', 5, '123432211'),
('n_tri', 8, '023451232'),
('Giankost', 8, '023451232'),
('pavkie', 10, '23122345');

CREATE TABLE employee(
username varchar(12) NOT NULL ,
bio text ,
sistatikes varchar(35),
certificates varchar(35),
awards varchar(35),
exp_years tinyint(4),
firm char(9),
PRIMARY KEY(username),
CONSTRAINT EMPL_USER 
FOREIGN KEY (username) REFERENCES user(username)
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT EMPL_COMPANY
FOREIGN KEY (firm) REFERENCES company(AFM)
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into employee(username, bio, sistatikes, certificates,awards,exp_years,firm) values
('cleogeo', 'Cleomenis is a secodary education graduate who has long work experience in web programming technologies (has worked for than 25 years in the field).
 He has been also certified as a CISCO security expert (CCIE Security) and an IT project manager (PMI Project Management Professional and Project Management Professional).'
 , 'RecLetters.pdf', 'certifALL.pdf','The Employee of the Month',7,'023453344'),
('zazahir23', 'Mr Mobasher is a highly skilled web programmer who also has experience in 2d and 3d graphics generation as well as animation rendering.
 Moreover he has long experience with design, development and administration of large scale DBs, mostly relational.', 'Mobasher_rec.pdf', 'Mobasher-certif.pdf','Most Improved Performer',3,'023451232'),
('lionarF', 'Freddy is an experienced web programmer but has also worked on mobile apps development the last 5 years. He is a freelancer and can work from a distance. 
He can also manage 2d graphics and has long experience with DB scripting (My SQL, MariaDB, MS SQL Server and Oracle.', 'LionFr_letters.pdf', 'LionFR_cert.pdf','The Star Employee',5,'123432211'),
('liagourma', 'Mrs Liagkoumi has a long experience in NLP and more specifically Information Retrieval and has also long research background on both areas. In addition
 she has worked on large coprus datasets and data visualization algorithms.', 'lettersLiagk.pdf', 'trainingLiagk.pdf','Achiever of the Month',5,'561234561'),
('mnikol', 'Mr Nikolopoulos holds a Computer Science diploma and an MSc and has long work experience in AI applications as well as Robotics. He has also managed large 
R&D projects in these domains and has teaching and research experience as well. Please refer to his referral letters for more details.','referralLetNikol.pdf','degreesAndCertNikol.pdf','The Employee of the Month',8,'23122345'),
('abrown', 'Andrew has a strong theoretical background in Algorithms and Data Stuctures and has worked for more than a decade in a software house that specializes in high performance
 data management. He is well skilled in high complexity schemes and heavy load memory management.', 'lettersscannedMcBr.pdf', 'degrees-cert.pdf','Most Improved Performer',9,'023451232');

CREATE TABLE languages(
employee varchar(12),
lang SET ('EN','FR','SP','GR'),
PRIMARY KEY(employee,lang),
CONSTRAINT LAN_EMPL 
FOREIGN KEY (employee) REFERENCES employee(username)
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into languages (employee, lang) values 
('cleogeo', 'EN,SP,GR'),
('zazahir23', 'GR,EN'),
('lionarF', 'EN,FR'),
('liagourma', 'GR,EN'),
('mnikol', 'GR,FR'),
('abrown', 'EN,FR,SP');

CREATE TABLE project(
empl varchar(12) ,
num tinyint(4), 
descr text,
url varchar(60),
PRIMARY KEY(empl,num),
CONSTRAINT PRO_EMPL 
FOREIGN KEY (empl) REFERENCES employee(username)
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into project (empl, num, descr, url) values 
('abrown', 1, 'Minimal examples of data structures and algorithms in Python', 'https://github.com/a_brown/algorithms'),
('abrown', 2, 'Interactive Online Platform that Visualizes Algorithms from Code', 'https://github.com/a_brown/algorithm-visualizer'),
('abrown', 3, 'Repository which contains links and resources on different topics of Computer Science', 'https://github.com/a_brown/AlgoWiki'),
('mnikol', 1, 'Essential Cheat Sheets for deep learning and machine learning researchers', 'https://github.com/nikolo0p/cheatsheets-ai'),
('mnikol', 2, 'Python sample codes for robotics algorithms.', 'https://github.com/nikolo0p/PythonRobotics'),
('zazahir23',1,'Go Graphics - 2D rendering in Go with a simple API.','https://github.com/mob@s/gg'),
('zazahir23',2,'Draco is a library for compressing and decompressing 3D geometric meshes and point clouds. It is intended to improve the storage and transmission of 3D graphics.','https://github.com/mob@s/draco'),
('zazahir23',3,'Data Discovery and Lineage for Big Data Ecosystem.','https://github.com/linkedin/WhereHows'),
('lionarF', 1, 'HTML5 Mobile App UI templates created using Intel App Framework.', 'https://github.com/lionarGF/appframework-templates'),
('lionarF', 2, 'Mobile Version of Travel sample App using Couchbase Lite 2.0.', 'https://github.com/lionarFG/mobile-travel-sample'),
('lionarF', 3, 'Appium Demo App with clearly defined Page Object Pattern for React Native Mobile App. Test Language - Javascript.','https://github.com/lionarFG/Appium-Page-Object-Model-Demo'),
('liagourma', 1, 'WebGL2 powered geospatial visualization layers. offers an extensive catalog of pre-packaged visualization "layers", including ScatterplotLayer, ArcLayer, TextLayer, GeoJsonLayer, etc.
 The input to a layer is usually an array of JSON objects. Each layer offers highly-flexible API to customize how the data should be rendered.', 'https://github.com/liagk0R/deck.gl'),
('liagourma', 2, 'Messy datasets? Missing values? missingno provides a small toolset of flexible and easy-to-use missing data visualizations and utilities that allows a quick visual summary of the 
completeness (or lack thereof) of the dataset.','https://github.com/liagk0R/missingno'),
('liagourma', 3,'Repository to track the progress in Natural Language Processing (NLP), including the datasets and the current state-of-the-art for the most common NLP tasks','https://github.com/liagk0R/NLP-progress'),
('liagourma', 4,'Supporting Rapid Prototyping with a Toolkit (incl. Datasets and Neural Network Layers)', 'https://github.com/liagk0R/PyTorch-NLP');



CREATE TABLE degree(
titlos  varchar(50), 
idryma varchar(50)  ,
bathmida enum ('LYKEIO','UNIV','MASTER','PHD'),  
PRIMARY KEY (titlos,idryma)
);

insert into degree (titlos, idryma, bathmida) values 
('Lysium certificate', '2nd Lysium of Aigaleo', 'LYKEIO'),
('Computer and Infromatics Eng.', ' Patras University', 'UNIV'),
('Electrical and Computer Eng.', 'Metsovio Polytexneio', 'UNIV'),
('Computer Science Dipl.', 'Lancster University', 'UNIV'),
('Computer Vision and Modelling', 'Princeton University', 'MASTER'),
('Artificial Intelligence', ' Cambrigde University', 'MASTER'),
('Big Data and Analytics', ' Imperial College London', 'MASTER'),
('Advanced Rendering Techniques', 'Delft University of Technology', 'MASTER'),
('Computer Science and Engineering', 'Delft University of Technology', 'UNIV'),
('Data Science Bachelor','Eindhoven University of Technology', 'UNIV'),
('PDEng Data Science', 'Eindhoven University of Technology', 'PHD'),
('NLP related high efficiency algorithms', 'Patras University', 'PHD'),
('Big Data Structures and Algorithms', 'Technical University of Denmark', 'MASTER');


CREATE TABLE has_degree(
  degr_title varchar(50) NOT NULL,
  degr_idryma varchar(40) NOT NULL,
  empl_username varchar(12) NOT NULL,
  etos year(4),
  grade float(3,1),
  PRIMARY KEY (degr_title ,degr_idryma,empl_username),
  CONSTRAINT HAS_DEGR 
  FOREIGN KEY (degr_title, degr_idryma) REFERENCES degree(titlos, idryma) 
  ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT HAS_EMPL 
  FOREIGN KEY (empl_username) REFERENCES employee(username) 
  ON DELETE CASCADE ON UPDATE CASCADE
  );
  
insert into has_degree (empl_username, degr_title, degr_idryma, etos, grade) values 
('cleogeo','Lysium certificate', '2nd Lysium of Aigaleo', 1999, 19.2),
('zazahir23', 'Computer Science and Engineering', 'Delft University of Technology',2000, 8.2),
('zazahir23', 'PDEng Data Science', 'Eindhoven University of Technology',2006, 9),
('lionarF', 'Electrical and Computer Eng.', 'Metsovio Polytexneio', 1998, 7.6),
('lionarF', 'Computer Vision and Modelling', 'Princeton University', 2001, 8.5),
('liagourma', 'Computer and Infromatics Eng.', ' Patras University', 2003, 8.6),
('liagourma', 'Artificial Intelligence', ' Cambrigde University', 2008, 8),
('liagourma', 'NLP related high efficiency algorithms', 'Patras University', 2013, 9),
('mnikol', 'Computer Science Dipl.', 'Lancster University', 2001, 8.4),
('mnikol', 'Computer Vision and Modelling', 'Princeton University', 2006, 7.4),
('abrown','Data Science Bachelor','Eindhoven University of Technology',2004, 9.2),
('abrown','Big Data and Analytics', ' Imperial College London', 2006, 8),
('abrown','Big Data Structures and Algorithms', 'Technical University of Denmark', 2008, 8.2);


CREATE TABLE job(
id int(4) NOT NULL AUTO_INCREMENT ,
start_date date NOT NULL,
salary float(6,1),
position varchar (40),
edra varchar(45),
evaluator varchar(12) NOT NULL,
announce_date DATETIME,
submission_date DATE NOT NULL,
PRIMARY KEY(id),
CONSTRAINT JOB_EVAL 
FOREIGN KEY (evaluator) REFERENCES evaluator(username) 
ON DELETE CASCADE ON UPDATE CASCADE
);
insert into job (id,start_date, salary, position, edra, evaluator, announce_date, submission_date) values 
(1,'2019-01-01', 1800, 'data analyst', 'Patra, Greece', 'n_tri', '2018-07-13', '2018-12-20'),
(2,'2019-02-01', 1450, 'web programmer', 'Patra, Greece', 'n_tri', '2018-07-13', '2019-01-10'),
(3,'2019-02-01', 2100, 'mobile app developer', 'Patra, Greece', 'n_tri', '2018-10-24', '2018-01-12'),
(4,'2018-12-25', 2700, 'NLP expert', 'Peiraias, Greece', 'msmith', '2018-10-10', '2018-11-10'),
(5,'2019-03-01', 2100, 'Graphics designer', 'Peiraias, Greece', 'msmith', '2018-10-10', '2019-02-01'),
(6,'201-03-01', 2300, 'Visualization expert', 'Peiraias, Greece','Giankost', '2018-10-20', '2019-01-10'),
(7,'2019-05-01', 1850, 'web and mobile app programmer', 'Athina, Greece','papad', '2018-11-20', '2019-04-12'),
(8,'2019-05-01', 1600, 'graphics expert', 'Athina, Greece','bettyg', '2018-11-20', '2019-04-12'),
(9,'2019-05-01', 1850, 'DB expert', 'Athina, Greece','papad', '2018-11-20', '2019-04-12'),
(10,'2019-04-01', 2100, 'AI expert', 'Sofia, Bulgaria', 'pavkie', '2018-11-21', '2019-03-10'),
(11,'2019-02-01', 2600, 'Algorithmic efficiency expert', 'Sofia, Bulgaria', 'pavkie', '2018-11-01', '2019-01-16'),
(12,'2019-03-01', 2800, 'web and media programmer', 'Oxford, London', 'varcon82', '2018-11-01', '2019-01-03');


CREATE TABLE needs(
job_id int(4) ,
antikeim_title varchar(36),
PRIMARY KEY(job_id,antikeim_title),
CONSTRAINT NEED_JOB 
FOREIGN KEY (job_id) REFERENCES job(id) 
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT NEED_ANTIK 
FOREIGN KEY (antikeim_title) REFERENCES antikeim(title) 
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into needs (job_id, antikeim_title) values 
(1, 'Databases'),
(1,'Algorithms'),
(2,'Programming'),
(2,'Web Programming'),
(3, 'Mobile Apps'),
(3, 'Animation'),
(4, 'AI'),
(4, 'NLP'),
(5, 'Graphics'),
(6, 'Graphics'),
(6, 'Algorithms'),
(6, 'Programming'),
(7, 'Web Programming'),
(7, 'Mobile Apps'),
(8, '2D'),
(8, '3D'),
(9, 'Databases'),
(9, 'NoSQL DBs'),
(10, 'AI'),
(11, 'Complexity and Efficiency'),
(11, 'Algorithms'),
(12, 'Web Programming'),
(12, 'Mobile Apps'),
(12, 'Animation');



CREATE TABLE requestevaluation(
empl_username varchar(12) ,
job_id int(4) NOT NULL,
PRIMARY KEY(empl_username,job_id),
CONSTRAINT REQ_EMPL 
FOREIGN KEY (empl_username) REFERENCES employee(username) 
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT REQ_JOB 
FOREIGN KEY (job_id) REFERENCES job(id) 
ON DELETE CASCADE ON UPDATE CASCADE
);

insert into requestevaluation (empl_username, job_id) values 
('cleogeo',2),
('cleogeo',11),
('cleogeo',1),
('zazahir23',3),
('zazahir23',8),
('zazahir23',12),
('lionarF',3),
('liagourma',8),
('liagourma',5),
('liagourma',7),
('mnikol',4), 
('mnikol',8),
('abrown',1),
('abrown',9);



CREATE TABLE evaluation (
evaluation_id int(4) NOT NULL AUTO_INCREMENT ,
evaluation_job int(4) NOT NULL,
empl_username varchar(12) NOT NULL ,
manager_username varchar(12) NOT NULL, 
manager_report varchar(255) NOT NULL,
PRIMARY KEY (evaluation_id,evaluation_job,empl_username,manager_username),
CONSTRAINT E_JOB 
FOREIGN KEY (evaluation_job) REFERENCES job(id) 
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT E_EMPL
FOREIGN KEY (empl_username) REFERENCES employee(username) 
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT E_MAN
FOREIGN KEY (manager_username) REFERENCES manager(username) 
ON DELETE CASCADE ON UPDATE CASCADE
  );

insert into evaluation (evaluation_id,evaluation_job,empl_username,manager_username,manager_report)  values  
(1,2,'cleogeo','kamperis','good'),
(2,11,'cleogeo','kamperis',' very good '),
(3,1,'cleogeo','kamperis',' very good '),
(4,8, 'zazahir23','Petgedekakis','nice'),
(5,3,'zazahir23','Petgedekakis','very nice'),
(6,3,'lionarF','npeake0','he is very hardworking '),
(7,5,'liagourma','hmcgilvray1','he is very hardworking '),
(8,8,'liagourma','hmcgilvray1','he is very hardworking '),
(9,4,'mnikol','mswaton2','very good'),
(10,8,'mnikol','mswaton2','good'),
(11,1,'abrown','Petgedekakis','very nice'),
(12,9,'abrown','Petgedekakis','very nice');
  
CREATE TABLE grades (
id int(4) ,
interview_grade_1  ENUM ('0','1','2','3','4'),
report_grade_2  ENUM('0','1','2','3','4') ,
bio_grade_3  ENUM('0','1','2'),
PRIMARY KEY (id),
CONSTRAINT GRAD_EVAL
FOREIGN KEY (id) REFERENCES evaluation(evaluation_id)
ON DELETE CASCADE ON UPDATE CASCADE
  );
  
insert into grades(id,interview_grade_1,report_grade_2,bio_grade_3) values
(1,1,2,1),
(2,1,2,2),
(3,2,4,2),
(4,3,1,3),
(5,4,5,1),
(6,3,2,2),
(7,2,1,3),
(8,5,3,1),
(9,3,4,1),
(10,1,1,NULL),
(11,3,4,1),
(12,3,5,3);


CREATE TABLE evaluation_result(
EvId int(4),
empl_username varchar(12), 
job_id  int(4),
grade int(4),
comments varchar(255),
PRIMARY KEY (EvId,empl_username),
CONSTRAINT RES_EMPL
FOREIGN KEY (empl_username) REFERENCES employee(username)
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT RES_EVAL
FOREIGN KEY (EvId) REFERENCES evaluation(evaluation_id)
ON DELETE CASCADE ON UPDATE CASCADE,
CONSTRAINT RES_JOB
FOREIGN KEY (job_id) REFERENCES job(id)
ON DELETE CASCADE ON UPDATE CASCADE
  );  
  
insert into evaluation_result(EvId,empl_username,job_id,grade,comments) values
(3,'cleogeo',1,6,'Cleomenis Georgiadis is very hardworking'),
(5,'zazahir23',3,7,'Ahmet Mobasher-Hirs is very hardworking'),
(8,'liagourma',8,5, 'Maria Liagkoumi is very hardworking'),
(11,'abrown',1,5,'Andrew McBrown is very hardworking'),
(12, 'abrown',9,8,'Andrew McBrown is very hardworking'); 

CREATE TABLE admin(
administrator varchar(12),
PRIMARY KEY (administrator),
CONSTRAINT ADM_USER
FOREIGN KEY (administrator) REFERENCES user(username)
ON DELETE CASCADE ON UPDATE CASCADE
);
insert into admin values ('adaham');


CREATE TABLE report_evaluation(
username_admin varchar(12),
vathmos ENUM('1','2','3','4','5','6','7','8','9','10'),
comments text,
name varchar(25),
surname varchar(35),
PRIMARY KEY (username_admin),
CONSTRAINT REP_EV_AD
FOREIGN KEY (username_admin) REFERENCES admin(administrator)
ON DELETE CASCADE ON UPDATE CASCADE  
);
insert into report_evaluation(username_admin,vathmos,name,surname) values
('adaham',10,'Nikolaos', 'Katseris');

  
CREATE TABLE log (
log_id int(4) NOT NULL AUTO_INCREMENT,
username varchar(12) NOT NULL,
date DATETIME,
state ENUM ('success','failure'),
type   ENUM ('insert','update','delete'),
table_name varchar(30),
PRIMARY KEY (log_id),
CONSTRAINT LOG_US
FOREIGN KEY (username) REFERENCES user(username)
ON DELETE CASCADE ON UPDATE CASCADE
);




show tables;




