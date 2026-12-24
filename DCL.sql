create user 'Hasnaa'@'localhost' identified by 'Hasna123';
select user,host from mysql.user;
Grant select,insert on Employeees to 'Hasnaa'@'localhost';
revoke select,insert on Employeees from 'Hasnaa'@'localhost';