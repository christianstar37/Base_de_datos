# Christian Castillo Díaz
create database empleados_departamentos;
use empleados_departamentos;

create table DEPARTAMENTOS (
	Codigo int primary key,
    nombre varchar (100),
    Presupuesto int
);

create table EMPLEADOS (
	DNI varchar(8) primary key,
    Nombre varchar(100),
    Apellidos varchar (255),
    Departamento int,
	constraint empleados_fk foreign key (Departamento) references DEPARTAMENTOS(Codigo)
);

insert into DEPARTAMENTOS values
	(1, "Electrónica", 30000),
	(2, "Cálculo", 15000),
	(14, "Informática", 50000),
	(77, "Investigación", 65892);
    
insert into EMPLEADOS values
	("12345678", "Elisa", "San Clon", 14),
	("78945612", "Juan", "Mar Sinfin", 2),
	("11111111", "Pedro", "Boca Plata", 77),
	("22222222", "Ana", "Pérez Pérez", 1),
	("33333333", "Lucía", "Guerra Paz", 77),
	("32165498", "Antonio", "Oliver Truco", 14);

# Christian Castillo Díaz
insert into DEPARTAMENTOS values (11, "Calidad", 40000);
insert into EMPLEADOS values ("89267109", "Esther", "Vázquez", 11);

# Christian Castillo Díaz
update DEPARTAMENTOS set Presupuesto = Presupuesto * 0.90;
select * from DEPARTAMENTOS;

# Christian Castillo Díaz
update EMPLEADOS set Departamento = 14 where Departamento = 77;
select * from EMPLEADOS;

# Christian Castillo Díaz
delete from EMPLEADOS where Departamento = 14;
select * from EMPLEADOS;

# Christian Castillo Díaz
delete from EMPLEADOS where Departamento in (select Codigo from DEPARTAMENTOS where Presupuesto > 60000);
select * from EMPLEADOS;

# Christian Castillo Díaz
delete from EMPLEADOS;
select * from EMPLEADOS;
