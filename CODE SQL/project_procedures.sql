use staffevaluation;

DROP PROCEDURE IF EXISTS procedure1;
DELIMITER $
CREATE PROCEDURE procedure1(in Empl_Name varchar(12),in Empl_Surname varchar(12))
BEGIN

declare flag int;
declare Requests int(4);


declare EvResult_id INT(4);
declare id_job INT(4);
declare id_evaluation int(4);
declare empl_res varchar(12);
declare empl_username varchar(12);

declare vathmos1 enum('0','1','2','3','4');
declare vathmos2 enum('0','1','2','3','4');
declare vathmos3 enum('0','1','2');

declare Evaluation_Comments varchar(255);
declare Man_Report varchar(255);

declare Telikos_Grade int(4);
declare Eval_name varchar(25);
declare Eval_surname varchar(35);


declare Position varchar(40);
declare Edra varchar(45);
declare Salary float(6,1);

declare Message varchar(40);

declare count1 int(4);

declare a_user varchar(12);
declare b_user varchar(12);

/*στην οποία δίνεται το όνομα και επώνυμο υπαλλήλου και εμφανίζονται (α) όλες οι αιτήσεις του*/
declare cursor1 cursor for 
select user.name, user.surname,requestevaluation.job_id from user
inner join employee on employee.username=user.username
inner join requestevaluation on requestevaluation.empl_username=employee.username
where user.name=Empl_Name and user.surname=Empl_Surname;

/*(β) οι τελικές αξιολογήσεις του που έχουν ολοκληρωθεί*/
declare cursor2 cursor for 
select evaluation_result.EvId, evaluation.evaluation_id ,evaluation.evaluation_job,
evaluation_result.empl_username,employee.username,grades.interview_grade_1, 
grades.report_grade_2, grades.bio_grade_3,evaluation.manager_report,
evaluation_result.comments from evaluation
left join evaluation_result on evaluation_result.EvId=evaluation.evaluation_id
left join grades on grades.id=evaluation.evaluation_id
left join employee on evaluation.empl_username=employee.username
left join user on employee.username=user.username
where user.name=Empl_Name and user.surname=Empl_Surname;

/*(γ) το όνομα και επώνυμο του αντίστοιχου αξιολογητή.*/
declare cursor3 cursor for
select u1.name,u1.surname, u2.name, u2.surname, job.position,job.edra,job.salary,job.id, evaluation_result.empl_username,employee.username from user as u1
inner join employee on u1.username=employee.username
inner join requestevaluation on employee.username=requestevaluation.empl_username
inner join job on requestevaluation.job_id=job.id
inner join evaluator on job.evaluator=evaluator.username
inner join user as u2 on u2.username=evaluator.username
inner join evaluation_result on evaluation_result.job_id=job.id
inner join evaluation on evaluation_result.EvId=evaluation.evaluation_id
where u1.name=Empl_Name and u1.surname=Empl_Surname;

declare continue handler for not found set flag=1;

set flag=0;
open cursor1;
repeat
fetch cursor1 into Empl_Name, Empl_Surname, Requests;
if(flag=0) then
          if (Requests is not null) then
          select  Empl_Name, Empl_Surname, Requests;
          
          
end if ;
          
end if;

until(flag=1) 
end repeat;
close cursor1;


set flag=0;
OPEN cursor2;
repeat
FETCH cursor2 into EvResult_id, id_evaluation, id_job,empl_res,empl_username,
                  vathmos1, vathmos2, vathmos3, Man_Report, Evaluation_Comments;
if(flag=0) then
    if(empl_res=empl_username && EvResult_id=id_evaluation) then
    set Message='COMPLETED';
    select Message ,EvResult_id, id_evaluation, id_job,empl_username,vathmos1, vathmos2, vathmos3,Man_Report, Evaluation_Comments,
    sum((CAST(CAST(vathmos1 AS CHAR) AS UNSIGNED INTEGER)
    +CAST(CAST(vathmos2 AS CHAR) AS UNSIGNED INTEGER)
    +CAST(CAST(vathmos3 AS CHAR) AS UNSIGNED INTEGER))) as Telikos_Grade;
    elseif (EvResult_id is null ) THEN
    set Message ='Evaluation in progress ...';
    select Message,EvResult_id,id_evaluation, id_job,empl_username, vathmos1, vathmos2, vathmos3,Man_Report, Evaluation_Comments;
    end if;
end if;
until(flag=1)
end repeat;
close cursor2;

set flag=0;
OPEN cursor3;
repeat
FETCH cursor3 into Empl_Name, Empl_Surname, Eval_name, Eval_surname, Position,Edra,Salary,id_job,a_user,b_user;
if(flag=0) then
      if(a_user=b_user) then
      select Empl_Name, Empl_Surname, Eval_name, Eval_surname,Position,Edra,Salary,id_job;
      end if;
end if;
until(flag=1)
end repeat;
close cursor3;


/* periptosi na mhn yparxoun requests gia auton ton employee ,kwdikas na emfanizei minima  */
select count(requestevaluation.job_id)from user
inner join employee on employee.username=user.username
inner join requestevaluation on requestevaluation.empl_username=employee.username
where user.name=Empl_Name and user.surname=Empl_Surname into count1;
if(count1=0)then
          select 'There are no applications';
          end if;
 
end$
delimiter ;


call procedure1( 'Cleomenis', 'Georgiadis');
call procedure1('Freddy', 'Lionar');
call procedure1('Manolis', 'Nikopoloulos');
/* kwdikas gia tin periptwsi na mhn yparxoun katholou aithseiw apo auton ton employee
delete from requestevaluation where empl_username='lionarF';
delete from evaluation where empl_username='lionarF';
call procedure1('Freddy', 'Lionar');*/


DROP PROCEDURE IF EXISTS procedure2;
DELIMITER $
CREATE PROCEDURE procedure2(in thesi int(4),in Evaluator varchar(12))
BEGIN

declare flag int;
declare vathmos_1 enum('0','1','2','3','4');
declare vathmos_2 enum('0','1','2','3','4');
declare vathmos_3 enum('0','1','2');
declare Telikos_for_storage int(4);
declare Evaluation int(4);
declare Employee varchar(12);
declare EvResult_id int(4);

declare cursor2 CURSOR FOR
select evaluation.evaluation_id,evaluation.evaluation_job,evaluation.empl_username,grades.interview_grade_1,
grades.report_grade_2,grades.bio_grade_3,evaluation_result.EvId from evaluation
left join grades on grades.id =evaluation.evaluation_id
left join evaluation_result on evaluation_result.EvId= evaluation.evaluation_id
left join job on job.id=evaluation.evaluation_job
left join employee on employee.username=evaluation.empl_username
where grades.interview_grade_1 is not null
and  grades.report_grade_2 is not null 
and  grades.bio_grade_3 is not null 
and  job.id=thesi and job.evaluator=Evaluator;
declare continue handler for not found set flag=1;
set flag=0;
open cursor2;
repeat
fetch cursor2 into  Evaluation ,thesi,Employee,vathmos_1,vathmos_2,vathmos_3,EvResult_id;

if (flag=0) then
          if(EvResult_id is null) then
		  select sum(cast(cast(vathmos_1 AS char)  AS UNSIGNED INTEGER)
          +CAST(CAST(vathmos_2 AS CHAR) AS UNSIGNED INTEGER)
          +CAST(CAST(vathmos_3 AS CHAR) AS UNSIGNED INTEGER)) into Telikos_for_storage;
          select Evaluation ,thesi,Employee,vathmos_1,vathmos_2,vathmos_3,EvResult_id,Telikos_for_storage;
          insert into evaluation_result (EvId,empl_username,job_id,grade )  values (Evaluation,Employee,thesi,Telikos_for_storage);
          else
          select 'Final result is exists ';
          end if;
end if;
until(flag=1)
end repeat;
close cursor2;
end$
delimiter ;


/*example 1  einai oles olokliromenes-Yparxei hdh telikos vathmos */
call procedure2(1,'n_tri');
/*example 2 mia einai olokliromeni kai h alli prpei na ginei calculate o telikos vathmos */
call procedure2(3,'n_tri');
/* example me null ena toulaxiston vathmo,  an exei ektelestei prwta 
to procedure 1 to provlima tha exei diorthothei kai tha ektelestei kanonika to 
procedure 2 me auto san eisodo alliws tipota gia auto */
call procedure2(8,'bettyg');


select * from evaluation_result;

DROP PROCEDURE IF EXISTS procedure3;
DELIMITER $
CREATE PROCEDURE procedure3(in JOB int(4))
BEGIN
declare flag int;
declare EvResult_id int(4);
declare Evaluation int(4);
declare Employee varchar(12);
declare EmployeeRequest varchar(12);
declare Message1 varchar(222);
declare Message2 varchar(222);
declare Message3 varchar(222);


declare count1 int;
declare count2 int;
declare count3 int;
declare count4 int;
declare value1 int;
declare value2 int;
declare value3 int;

declare cursor3 cursor for
select job.id ,evaluation_result.EvId,evaluation.evaluation_id,evaluation.empl_username,
count(evaluation.evaluation_job),count(evaluation_result.job_id),count(job.id),count(requestevaluation.job_id) from job
left join requestevaluation on requestevaluation.job_id=job.id
left join evaluation on evaluation.evaluation_job=job.id
left join evaluation_result on evaluation_result.EvId=evaluation.evaluation_id
where job.id=JOB group by evaluation.evaluation_id order by evaluation.empl_username desc;
declare continue handler for not found set flag=1;

set flag=0;
open cursor3;
set value1=0;
set value2=0;
set value3=0;
repeat
fetch cursor3 into JOB ,EvResult_id , Evaluation,Employee,count1,count2,count3,count4;
/*count1=evaluation.evaluation_job  ,count2=evaluation_result.job_id ,count3=job.id, count4=requestevaluation.job_id*/
if (flag=0)  then 
        
		if(count1=count2 && count2=count4 && count1<>0 && count2<>0 &&count4<>0 ) then
        set Message1='COMPLETED';
        select Message1, JOB, EvResult_id, Evaluation, Employee;
        /* ousiastika krataw ton arithmo twn requests gia to job sto value1*/
        set value1=value1+1;

        elseif(count1>count2 ||count4>count1) then
        set Message2='NOT COMPLETED';
        select Message2,'Evaluation is on hold...', JOB, EvResult_id, Evaluation, Employee;
        set value3=1;
        
        
        elseif (count1=0 && count2=0 && count4=0 && count3<>0) then
        set Message3='THERE ARE NOT REQUESTS';
        select Message3;
        set value3=2;

        end if;
end if;
/* metraei poses fores ginetai o kwdikas tou repeat*/
set value2=value2+1;
until(flag=1)

end repeat;
if(value1+1=value2) THEN
set Message3='ALL EVALUATIONS ARE COMPLETED';

select Message3;

elseif(value3=1) THEN
set Message3='SOME EVALUATIONS ARE NOT COMPLETED';
select Message3;

elseif (value3=2) THEN
set Message3='THERE IS NO CANDIDATES FOR THIS JOB';
select Message3;

end if;
close cursor3;
end$
delimiter ;
/* example for :ALL EVALUATIONS ARE COMPLETED */
call procedure3(1);
/* example for :SOME EVALUATIONS ARE NOT COMPLETED */
call procedure3(8);
/* example for :THERE IS NO CANDIDATES FOR THIS JOB*/
call procedure3(6);


