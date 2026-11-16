# Christian Castillo Díaz
create database articulo_fabricante;
use articulo_fabricante;

create table FABRICANTES (
	Codigo int primary key auto_increment,
    Nombre varchar(100)
);

create table ARTICULOS (
	Codigo int primary key,
    Nombre varchar(100),
    Precio decimal(7,2),
    Fabricante int,
    constraint articulos_fk foreign key (Fabricante) references FABRICANTES(Codigo)
);

insert into FABRICANTES values 
	(1, "Electrónica Tomás SL"),
    (2, "Finjo&French"),
	(3, "Casanova y hermanos"),
    (4, "FuchiMoji Corporation SA");

insert into ARTICULOS values 
	(12, "Tornillo plata", 0.01, 1),
	(78, "Silla ruedas Chen", 21.41, 3),
	(11, "Mesa bajo teclado Dama", 39.99, 4),
	(22, "Base monitor LK", 21.99, 2),
	(333, "Sacapuntas eléctrico DJS", 14.32, 2),
    (498, "Base webcam DigiWebTour", 9.45, 1);    

insert into ARTICULOS values (666, "Borrador pizarra demonio", 5.99, 2);

# Christian Castillo Díaz
update ARTICULOS 
set precio = precio * 1.05
where Fabricante = 2;

select precio from ARTICULOS;

# Christian Castillo Díaz
update ARTICULOS 
set precio = precio - 0.50
where precio >= 10;

select precio from ARTICULOS;

# Christian Castillo Díaz
update ARTICULOS 
set codigo = 123
where codigo = 333;

select * from ARTICULOS;

# Christian Castillo Díaz
update ARTICULOS 
set fabricante = 3
where Fabricante = 2;

select * from ARTICULOS;

# Christian Castillo Díaz
delete from FABRICANTES where codigo = 2;
select * from FABRICANTES;

# Christian Castillo Díaz
update FABRICANTES set nombre = "Casanova e hijos" where nombre = "Casanova y hermanos";
select * from FABRICANTES;

# Christian Castillo Díaz
update FABRICANTES set codigo = 10 where codigo = 1;
select * from FABRICANTES;

# Christian Castillo Díaz
delete from ARTICULOS;
delete from FABRICANTES;

select * from ARTICULOS;
select * from FABRICANTES;