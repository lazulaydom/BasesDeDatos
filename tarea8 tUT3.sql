drop table if exists galeriaArte; 
create database if not exists galeriaArte; 
use galeriaArte; 

create table if not exists Artistas(
	cod_artistas varchar(15) primary key,
    nombre varchar(25),
    lugar_nacimiento varchar(25), 
    fecha_nacimiento varchar (25),
    estilo varchar(25) 
); 

create table if not exists Clientes(
	cod_clientes varchar(15) primary key,
    nombre varchar(25),
    saldo  decimal(10,2), 
    fecha_nacimiento varchar (25),
    estilo varchar(25) 
); 

