use hasna;
delimiter //
create function C_cube(num int)
returns int 
deterministic
begin
return (num*num*num);
end //
delimiter ;
select C_cube(3);
