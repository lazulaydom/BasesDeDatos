drop database if exists ejercicios; 
create database if not exists ejercicios; 
use ejercicios; 
create table if not exists balneario(
codigo_balneario int primary key,
nombre varchar(25) not null
);

create table if not exists tratamiento(
codigo_Tratamiento int primary key,
nombre varchar(25) not null,
costes integer not null, 
codigo_balneario int, 


constraint fk_tratamientos
 foreign key(codigo_balneario)
	references balneario(codigo_balneario)
on update cascade on delete no action
);
-- 10.1.2


-- create table if not exists clientes(
-- dni_cliente int primary key, 
-- nombre varchar(25)
-- );


-- create table if not exists empleados(
-- dni_empleado int primary key, 
-- nombre varchar(25)
-- );

-- create table if not exists Reservas(
-- id_reservas int primary key, 
-- entrada date, 
-- salida date,
-- dni_cliente int not null,
-- dni_empleado int  not null,

-- constraint fk_ReservasEmpleado
--  foreign key(dni_empleado)
-- 	references empleados(dni_empleado)
-- on update cascade on delete no action,

-- constraint fk_ReservasClientes
--  foreign key(dni_cliente)
-- 	references clientes(dni_cliente)
-- on update cascade on delete no action
-- );

-- create table if not exists habitaciones(
-- id_Habitacion int primary key, 
-- capacidad int not null, 
-- precio int not null
-- );

-- create table if not exists reserva_habitacion(
-- id_reservas int not null,
-- id_habitacion int not null,
-- personas int not null, 

-- primary key(id_Habitacion, id_reservas),
-- constraint fk_rh_reserva
--  foreign key(id_reservas)
-- 	reference Reservas (id_reservas)
-- on update cascade on delete no action,

-- constraint fk_cliente
--  foreign key(dni_cliente)
-- 	references clientes(dni_cliente)
-- on update cascade on delete no action
-- );


-- 10.3.3---------------------------------
-- create table if not exists hospital(
-- codigo_hospital int primary key, 
-- nombre varchar(25) not null, 
-- direccion varchar(50)
-- );

-- create table if not exists salas(
-- numero int primary key, 
-- codigo_hospital int primary key,
-- nombre varchar(25),

-- constraint fk_Hospitales
--  foreign key(codigo_hospital)
-- 	references hospitales(codigo_hospital)
-- on update cascade on delete no action

-- );

-- create table if not exists pacientes(
-- codigo_pacientes int primary key, 
-- dni_pacientes int UNIQUE, 
-- nombre varchar(25) not null,
-- apellido varchar(50) not null
-- );

-- create table if not exists salas_pacientes(
-- codigo_salasPacientes int primary key, 
-- fecha_inicio date not null,
-- fecha_fin date not null,

-- constraint fk_salasHospitales
--  foreign key(numero,codigo_hospital)
-- 	references salas(numero,codigo_hospital)
-- on update cascade on delete no action,

-- constraint fk_salasPacientes
--  foreign key(codigo_pacientes)
-- 	references pacientes(codigo_pacientes)
-- on update cascade on delete no action
-- );

-- actividad 7
create table if not exists departamento(
	id_departamento int primary key, 
    nombre varchar(20) not null, 
    division varchar(30) not null, 
    localidad varchar (30) not null, 
    id_personal int not null
		-- constraint fk_personal foreign key(id_personal)
-- 			references personal (id_personal)
	-- on update cascade on delete no action 			
); 

create table if not exists personal(
	id_personal int primary key, 
	nombre varchar (20) UNIQUE not null, 
    apellido1 varchar(20) not null, 
    apellido2 varchar (20) not null, 
    categoria varchar (50) not null, 
    fechaDeNacimiento date not null, 
    salario decimal (10,2) not null,
    extra decimal (10,2), 
    id_departamento int not null, 
		constraint fk_departamento foreign key(id_departamento)
			references departamento (id_departamento)
	on update cascade on delete no action 
);
-- departamento

insert into departamento (id_departamento, nombre, division, localidad, id_personal) 
values (001, 'IT', 'Datos y Sistemas', 'Pamplona', 1);

insert into departamento (id_departamento, nombre, division, localidad, id_personal) 
values (002, 'Marketing', 'Publicidad', 'Madrid', 2);

insert into departamento (id_departamento, nombre, division, localidad, id_personal) 
values (003, 'Recursos Humanos', 'Gestión de Talento', 'Bilbao', 3);

insert into departamento (id_departamento, nombre, division, localidad, id_personal) 
values (004, 'IT', 'Soporte Técnico', 'Pamplona', 4);

-- Personal
Insert into personal (id_personal,nombre,apellido1,apellido2,categoria,fechaDeNacimiento,salario,extra,id_departamento) 
values (1, 'Lucía', 'Rodriguez', 'Trias', 'Data analyst ', '1998-06-15', 2600.00, 150.00, 001);

Insert into personal (id_personal,nombre,apellido1,apellido2,categoria,fechaDeNacimiento,salario,extra,id_departamento) 
values (2, 'Ana', 'Sanchez', 'Iriarte', 'Proyect Manager', '1990-09-22', 2900.00, 300.00, 002);   

Insert into personal (id_personal,nombre,apellido1,apellido2,categoria,fechaDeNacimiento,salario,extra,id_departamento) 
values (3, 'Hugo', 'etxeberri', 'Irundain', 'Consultor de RRHH', '1983-05-04', 1420.00, 50.00, 003);  

Insert into personal (id_personal,nombre,apellido1,apellido2,categoria,fechaDeNacimiento,salario,extra,id_departamento) 
values (4, 'Marcos', 'Huarte', 'Muñoz', 'Admin_Sistemas', '2000-02-27', 2400.00, 150.00, 004);
 
 
alter table departamento
	add constraint fk_personal 
		foreign key(id_personal)
			references personal (id_personal);
            
alter  table personal add contratacion date;  
 
alter table personal drop column contratacion; 

