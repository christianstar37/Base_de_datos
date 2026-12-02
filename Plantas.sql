# Christian Castillo Díaz
create database Plantas;
use Plantas;
create table PLANTAS (
	id_planta int primary key,
    nombre varchar(50),
    tipo varchar(30),
    descripcion text
);
create table CUIDADOS (
	id_cuidado int primary key,
    id_planta int,
    frecuencia_riego varchar(20),
    luz_recomendada varchar(30),
    constraint cuidados_fk foreign key (id_planta) references PLANTAS(id_planta)
);

insert into PLANTAS values 
	(1, "Poto", "Trepadora", "Planta resistente"),
    (2, "Sansevieria", "Interior", "Purifica el aire"),
    (3, "Orquídea", "Flor", "Flores duraderas"),
    (4, "Cactus", "Suculenta", "Poco riego");
    
insert into CUIDADOS values
	(1, 1, "Cada 7 días", "Luz indirecta"),
    (2, 2, "Cada 15 días", "Luz baja"),
    (3, 3, "Cada 10 días", "Luz brillante"),
    (4, 4, "Cada 20 días", "Mucha luz");

# Christian Castillo Díaz
insert into PLANTAS values (5, "Ficus", "Árbol", "Planta de interior");
insert into CUIDADOS values (5, 5, "Cada 5-7 días", "Luz indirecta");
insert into CUIDADOS (id_cuidado, id_planta) values (6, 10);

# Christian Castillo Díaz
update PLANTAS set descripcion = "Resistente y purificadora" where nombre = "Sansevieria";
update CUIDADOS set frecuencia_riego = "Cada 15 días" where id_planta = (select id_planta from PLANTAS where nombre = "Cactus");
update PLANTAS set nombre = "Orquidea Phalaenopsis" where nombre = "Orquídea";

# Christian Castillo Díaz
delete from CUIDADOS where id_cuidado = 4;
delete from PLANTAS where tipo = "Suculenta";
delete from CUIDADOS where id_planta = (select id_planta from PLANTAS where nombre = "Poto");
delete from PLANTAS where nombre = "Poto";
select * from PLANTAS;
select * from CUIDADOS;

# Christian Castillo Díaz
truncate CUIDADOS;
describe CUIDADOS;

# Christian Castillo Díaz
drop table CUIDADOS;
drop table PLANTAS;
show tables;
