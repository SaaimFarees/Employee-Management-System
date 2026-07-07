create procedure insert_sp
@Employee_Id int,
@Employee_Name varchar(50),
@Department varchar(50),
@Address varchar(50),
@Phone_No bigint
as
begin
insert into EMS_table (Employee_Id,Employee_Name,Department,Address,Phone_No) values(@Employee_Id,@Employee_Name,@Department,@Address,@Phone_No);
end

exec insert_sp 1,'Farees','IT','Chennai',9090909090

create procedure display_sp
as
begin
select * from EMS_table
end

create procedure updates_sp
@Employee_Id int,
@Employee_Name varchar(50),
@Department varchar(50),
@Address varchar(50),
@Phone_No bigint
as
begin
update EMS_table set Employee_Name=@Employee_Name,Department=@Department,Address=@Address,Phone_No=@Phone_No where Employee_Id=@Employee_Id
end

create procedure delete_sp
@Employee_Id int
as 
begin
delete EMS_table where Employee_id=@Employee_Id
end

create procedure search_sp
@Employee_Id int
as
begin
select * from EMS_table where Employee_id=@Employee_Id
end