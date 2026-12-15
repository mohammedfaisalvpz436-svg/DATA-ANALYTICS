create database players;
use players;
create table stats (
goals int primary key,
first_name varchar(50)not null,
assist int,
second_name varchar(50),
club varchar(50)
);
insert into stats values
(1001,'cristiano',550,'ronaldo','real_madrid'),
(1000,'lional',900,'messi','barcelona'),
(200,'lamine',250,'yamal','barcelona'),
(300,'luka',500,'modric','real_madrid'),
(601,'tony',550,'kroos','real_madrid'),
(600,'kylian',600,'mbappe','real_madrid'),
(350,'gabriel',110,'jesus','arsenal'),
(205,'harry',500,'kane','bayern'),
(250,'karim',600,'benzema','real_madrid'),
(100,'sergio',150,'ramos','real_madrid');
select * from stats


