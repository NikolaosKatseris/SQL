use staffevaluation;

SET SQL_SAFE_UPDATES = 0;

DROP TRIGGER IF EXISTS insert_job;
DELIMITER $
CREATE TRIGGER insert_job BEFORE INSERT ON job FOR EACH ROW
begin
declare katastasi ENUM ('success','failure');
set katastasi = 'success';
/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) values 
(NEW.evaluator, now(), katastasi,'insert','job');
end $
DELIMITER ; 
select * from job;
insert into  job (start_date,salary,position,edra,evaluator,announce_date ,submission_date) values 
('2019-07-05', 1910, 'Software developer', 'Patra, Greece', 'papad', '2018-07-11', '2018-12-21');

DROP TRIGGER IF EXISTS update_job;
DELIMITER $
CREATE TRIGGER update_job BEFORE UPDATE ON job FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');

if (exists(select job.evaluator,user.username from user 
inner join evaluator on evaluator.username=user.username
inner join job on job.evaluator=evaluator.username 
where OLD.id<>NEW.id or OLD.evaluator<>NEW.evaluator))
then
set katastasi='failure';
set NEW.id=OLD.id;
set NEW.evaluator=OLD.evaluator;
else
set katastasi='success';
end if;

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) values 
(NEW.evaluator, now(), katastasi,'update','job');
end$

DELIMITER ; 
update job set  job.salary=2867 ,job.position='Software developer_1'  where job.position='Software developer';
update job set  job.salary=2555 ,job.position='Software developer_2', job.evaluator='lalalala' where job.position='Software developer_1';
select * from job;

DROP TRIGGER IF EXISTS delete_job;
DELIMITER $
CREATE TRIGGER delete_job BEFORE DELETE ON job FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');
set katastasi = 'success';
/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) values 
(OLD.evaluator, now(), katastasi,'delete','job');
end$
DELIMITER ; 
select * from job;
delete from job where id=4;

DROP TRIGGER IF EXISTS insert_employee;
DELIMITER $
CREATE TRIGGER insert_employee BEFORE INSERT ON employee FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');
set katastasi = 'success';

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) 
select manager.username , now(), katastasi,'insert','employee'
from user 
inner join manager on manager.username = user.username
where manager.firm = NEW.firm;
END$
DELIMITER ;
select * from employee;
/*den mporei na iparxei sto employee kai oxi sto user logo tou foreign key*/
delete from employee where username ='liagourma';
insert into employee(username,exp_years,firm) values ('liagourma',5,'561234561');


DROP TRIGGER IF EXISTS update_employee;
DELIMITER $
CREATE TRIGGER update_employee BEFORE UPDATE ON employee FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');

if (exists (select employee.username,employee.firm from employee
where  OLD.sistatikes=NEW.sistatikes and OLD.certificates =NEW.certificates 
and OLD.awards=NEW.awards))
then
set katastasi='failure';
/*γίνεται η ενημέρωση αλλά θα διατηρεί την προηγούμενη τιμή στα πεδία αυτά*/
set NEW.username=OLD.username;
set NEW.bio=OLD.bio;
set NEW.firm=OLD.firm;
set NEW.exp_years=OLD.exp_years;
else
/*γίνεται η ενημέρωση αλλά θα διατηρεί την προηγούμενη τιμή στα πεδία αυτά*/
set NEW.username=OLD.username;
set NEW.bio=OLD.bio;
set NEW.firm=OLD.firm;
set NEW.exp_years=OLD.exp_years;
set katastasi='success';
end if;

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) 
select manager.username , now(), katastasi,'update','employee'
from user 
inner join manager on manager.username = user.username
where manager.firm = NEW.firm;
END$
DELIMITER ;

select * from employee;
update employee set awards='Most Improved Achiever of the Month' where username='zazahir23';

DROP TRIGGER IF EXISTS delete_employee;
DELIMITER $
CREATE TRIGGER delete_employee BEFORE DELETE ON employee FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');
set katastasi = 'success';

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) 
select manager.username , now(), katastasi,'delete','employee'
from user 
inner join manager on manager.username = user.username
where manager.firm = OLD.firm;
END$
DELIMITER ;

select * from employee;
delete from employee  where username= 'liagourma';

DROP TRIGGER IF EXISTS insert_requestevaluation;
DELIMITER $
CREATE TRIGGER insert_requestevaluation BEFORE INSERT ON requestevaluation FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');
set katastasi = 'success';

/*katagrafi sindesis*/
insert into log (username, date, state, type, table_name) values
(NEW.empl_username , now() , katastasi, 'insert','requestevaluation');
END$
DELIMITER ;


select * from requestevaluation;
/* example gia update*/
insert into requestevaluation   values ('cleogeo', 5);

/*example gia delete*/
insert into  requestevaluation values  ('abrown', 2);

DROP TRIGGER IF EXISTS update_requestevaluation;
DELIMITER $
CREATE TRIGGER update_requestevaluation BEFORE UPDATE ON requestevaluation FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');

if (exists(select empl_username ,job_id from requestevaluation
where OLD.empl_username=NEW.empl_username
and OLD.job_id=NEW.job_id)) 
then
set katastasi='failure';
else
set katastasi='success';
end if;

/*katagrafi sindesis*/
insert into log (username, date, state, type, table_name) values
(NEW.empl_username , now(), katastasi, 'update','requestsevaluation');
END$
DELIMITER ;

select * from requestevaluation;
update requestevaluation set job_id=10 where empl_username= 'cleogeo'and job_id=5;

DROP TRIGGER IF EXISTS delete_requestevaluation;
DELIMITER $
CREATE TRIGGER delete_requestevaluation BEFORE DELETE ON requestevaluation FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');
set katastasi = 'success';

/*katagrafi sindesis*/
insert into log (username, date, state, type, table_name) values
(OLD.empl_username , now(), katastasi, 'delete','requestsevaluation');
END$
DELIMITER ;

select * from requestevaluation;
delete from requestevaluation where empl_username= 'abrown'and job_id=2;




DROP TRIGGER IF EXISTS update_company;
DELIMITER $
CREATE TRIGGER update_company BEFORE UPDATE ON company FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');

if ( exists (select company.AFM , company.DOY , company.name from company 
where OLD.AFM=NEW.AFM and OLD.DOY=NEW.DOY and OLD.name=NEW.name))then
set katastasi = 'success';
else 
set katastasi ='failure';
set   NEW.AFM=OLD.AFM;
set   NEW.DOY=OLD.DOY;
set   NEW.name=OLD.name;
end if;

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) 
select manager.username , now(), katastasi,'update','company'
from user 
inner join manager on manager.username = user.username
where manager.firm = NEW.AFM;
END$
DELIMITER ;

select * from company ;

update company set DOY='K Patras' where AFM='023453344';
update company set DOY='G Patras',street='Gounari' where AFM='123432211';
update company set name='DELICIUS' where AFM='023453344';
update company set street='Eglikados',num=45 where AFM=023451232;
update company set AFM='88888561' where AFM='561234561';
update company set AFM='77788561',street='Brick Lane',num=66 where AFM='561234561';




DROP TRIGGER IF EXISTS update_user;
DELIMITER $
CREATE TRIGGER update_user BEFORE UPDATE ON user FOR EACH ROW
BEGIN
declare katastasi ENUM ('success','failure');

if(exists(select user.username from user
    inner join manager on manager.username=user.username
    where OLD.username<>NEW.username and user.username=OLD.username ))then
    set katastasi ='failure';
    set NEW.username=OLD.username;

else if (exists(select user.username from user
    inner join employee on employee.username=user.username
    where OLD.username<>NEW.username and user.username=OLD.username))then
    set katastasi ='failure';
    set NEW.username=OLD.username;

else if (exists(select user.username from user
  inner join evaluator on evaluator.username=user.username
    where OLD.username<>NEW.username and user.username=OLD.username))then
    set katastasi ='failure';
    set NEW.username=OLD.username;
else 
set katastasi = 'success';

end if;
end if;
end if;

/*katagrafi sindesis*/
insert into log (username, date, state ,type,table_name) values 
(OLD.username, now(), katastasi,'update','user');

END$
DELIMITER ;
/* manager*/
update user set username='Kamp' where username='Kamperis';
update user set username='Kampe',name='Nikos' where username='Kamperis';
/*evaluator*/
update user set username='maik' where username='msmith' ;
update user set username='miltsotor',name='Miltos',surname= 'Sotirakopoulos' where username='msmith' ;
/*employee*/
update user set username='zalg' where username='zazahir23' ;
update user set username='zalgiris',name='Zalgos',email='zlagos@gmail.com' where username='zazahir23' ;
/*administrator*/
update user set username='Boss' where username='adaham' ;
update user set username='Bossad',name='jacob',email='jacob@gmail.com' where username='Boss' ;


select * from log ;
select * from user;


