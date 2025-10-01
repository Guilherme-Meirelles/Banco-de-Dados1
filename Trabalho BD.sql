DROP SCHEMA correios;
CREATE SCHEMA correios;
USE correios;

CREATE TABLE Sede 
( 
 Numero int not null,  
 Endereço varchar(30),
 primary key(Numero)
); 


CREATE TABLE Departamento 
( 
 Numero int not null,  
 Função varchar(30),  
 idSede int not null,
 primary key(Numero, idSede),
 foreign key(idSede) references Sede(Numero)
); 

CREATE TABLE Funcionario 
( 
 CPF Varchar(14) not null,  
 Nome varchar(30),  
 Data_Admissao date,
 primary key(CPF)
); 

CREATE TABLE Trabalha 
( 
   
 CPFFuncionario Varchar(14) not null,  
 idDepartamento int not null,
 idSede int not null,
 Cargo Varchar(30),
 primary key (CPFFuncionario, idDepartamento, idSede),
 foreign key (CPFFuncionario) references Funcionario(CPF),
 foreign key (idDepartamento) references Departamento(Numero),
 foreign key (idSede) references Departamento(idSede)
); 

CREATE TABLE Remetente 
( 
 CPF_CNPJ Varchar(18) not null,  
 Nome varchar(30),  
 CEP varchar(9),  
 Endereco varchar(30),  
 Cidade varchar(20),  
 Estado char(2),
 primary key(CPF_CNPJ)
); 

CREATE TABLE Categoria 
( 
 Numero int not null,  
 Descricao varchar(50),  
 primary key(Numero)
); 

CREATE TABLE Destinatario 
( 
 CPF_CNPJ varchar(18) not null,  
 Nome varchar(30),  
 CEP varchar(9),  
 Endereco varchar(30),  
 Cidade varchar(20),  
 Estado char(2),
 primary key(CPF_CNPJ)
); 

CREATE TABLE Sessao 
( 
 Numero int not null,  
 idSede int not null,
 primary key(Numero, idSede),  
 foreign key (idSede) references Sede(Numero)
); 

CREATE TABLE Carta 
( 
 Numero int not null,  
 Prazo_de_entrega date,
 DataEntregaFuncionario date,
 DataEntregaRemetente date, 
 idFuncionarioRecebe varchar(14), 
 idFuncionarioEntrega varchar(14),
 idRemetente varchar(18),  
 idCategoria int,  
 idDestinatario varchar(18), 
 primary key(Numero),
 foreign key (idFuncionarioRecebe) references Funcionario(CPF),
 foreign key (idFuncionarioEntrega) references Funcionario(CPF),
 foreign key (idCategoria) references Categoria(Numero),
 foreign key (idRemetente) references Remetente(CPF_CNPJ),
 foreign key (idDestinatario) references Destinatario(CPF_CNPJ)
); 

CREATE TABLE Sessao_Carta 
( 
 idCarta  int not null,  
 idSessao int not null,
 idSede int not null,
 Data_ date,  
 primary key (idCarta, idSessao, idSede),
 foreign key (idCarta) references Carta(Numero),
 foreign key (idSessao) references Sessao(Numero),
 foreign key (idSede) references Sessao(idSede)
); 

insert into Sede values (31, "Maringa Av. Herval - 32");
insert into Sede values (50, "Londrina Av. Morumbi - 540");
insert into Departamento values (45, "Comunicacoes", 31);
insert into Departamento values (45, "Marketing", 50);
insert into Departamento values (32, "Infraestrutura", 50);
insert into Departamento values (68, "Atendimento ao Cliente", 31);
insert into Departamento values (79, "Infraestrutura", 31);
insert into Funcionario values ("09545216920", "Adilson C.", '2020-1-4');
insert into Funcionario values ("12345678910", "Rodrigo M.", '2021-2-5');
insert into Funcionario values ("10987654321", "Valeria R.", '2023-7-10');
insert into Funcionario values ("08597134907", "Antonio V.", '2019-2-10');
insert into Funcionario values ("20267839164", "Carlos M.", '2022-4-23');
insert into Trabalha values ("10987654321", 45, 31, "Telefonista");
insert into Trabalha values ("09545216920", 32, 50, "Assistente Tecnico");
insert into Trabalha values ("10987654321", 68, 31, "Recepsionista");
insert into Trabalha values ("08597134907", 45, 31, "Suporte técnico");
insert into Trabalha values ("20267839164", 45, 50, "Comunicador Digital");
insert into Remetente values ("76528923471", "Guilherme José", "75014-180", "Rua das Violetas 34", "Arapongas", 'PR');
insert into Remetente values ("71276496451", "Ana Luiza", "75044-150", "Rua das Araras 124", "Maringa", 'PR');
insert into Remetente values ("09543274392", "Reginaldo Wellington", "28347-190", "Rua das Garças 34", "Presidente Prudente", 'SP');
insert into Destinatario values ("46929164128", "Aristides de Oliveira", "74239-000", "Av. Brasil 739", "Rio de Janeiro", 'RJ');
insert into Destinatario values ("61490857918", "Waldomiro das Cruzes", "27297-190", "Rua das Goteiras 341", "Nova Petropolis", 'RS');
insert into Destinatario values ("98927892477", "Barbara de Azevedo", "84327-670", "Av. das Peiras", "Guaraça", 'PR');
insert into Categoria values (15, "Multas");
insert into Categoria values (21, "Boletos");
insert into Categoria values (12, "Cartas Pessoais");
insert into Sessao values (12, 50);
insert into Sessao values (34, 50);
insert into Sessao values (34, 31);
insert into Sessao values (12, 31);
insert into Sessao values (23, 50);
insert into Carta values (5345,'2025-02-14',null,'2025-01-05', "09545216920", "10987654321", "76528923471", 15, "46929164128");
insert into Carta values (4235,null,'2024-11-4', '2024-09-05', "08597134907" , "09545216920", "76528923471", 15, "98927892477");
insert into Carta values (2345,'2023-01-14','2022-06-15','2022-04-05', "09545216920", "08597134907", "09543274392", 21, "46929164128");
insert into Carta values (1376,'2022-03-24','2022-04-02','2022-02-05', "12345678910" , "12345678910" , "71276496451", 12, "98927892477");
insert into Carta values (1342,null ,null,'2022-03-10', "20267839164", "09545216920", "71276496451", 21, "61490857918");
insert into Carta values (3456,'2024-03-14',null,'2024-02-25', "20267839164", "10987654321", "76528923471", 21, "46929164128");
insert into Carta values (2976,'2023-07-14','2023-06-17','2023-04-17', "08597134907", "09545216920", "09543274392", 15, "61490857918");
insert into Carta values (248,null,'2021-05-11','2021-03-24', "10987654321", "10987654321", "71276496451", 12, "98927892477");
insert into Sessao_Carta values (5345, 12, 50, '2025-01-19');
insert into Sessao_Carta values (5345, 34, 31, '2025-01-28');
insert into Sessao_Carta values (1376, 23, 50, '2022-03-12');
insert into Sessao_Carta values (2976, 12, 50, '2023-05-19');
insert into Sessao_Carta values (3456, 34, 50, '2024-02-28');

select *
from Departamento
where idSede = 50;

select Numero, idRemetente,idDestinatario
from Carta
where idFuncionarioRecebe = idFuncionarioEntrega;


select *
from Sessao
where Numero > 12
union
select Numero, idSede
from Departamento
where Numero < 50;




select CPF_CNPJ
from Remetente
except
select idRemetente
from Carta
where idFuncionarioEntrega = "10987654321";

select CPF
from Funcionario
INTERSECT
select CPFFuncionario
from Trabalha;

select Numero, DataEntregaRemetente
from Carta
where Numero > (select avg(Numero) from Carta);

select CPF_CNPJ, Nome
from Destinatario
where CPF_CNPJ in (select idDestinatario from Carta where idRemetente = "76528923471");

select *
from Categoria
where Numero > any (select Numero from Sessao where idSede = 31);


select Numero,idCategoria
from Carta
where exists (select * from Sessao_Carta where Carta.Numero = idCarta);

select *
from Sede
where numero > all (select min(numero) from departamento group by idSede);

select *
from Sessao
where (idSede, Numero) in (select idSede, Numero from Sessao_Carta where idCarta < 4000);




select Trabalha.Cargo, Funcionario.Nome
from Trabalha right outer join Funcionario on  Trabalha.CPFFuncionario = Funcionario.CPF;

select Departamento.Numero, Trabalha.Cargo
from Departamento left outer join Trabalha on Departamento.Numero = Trabalha.idDepartamento;

select Count(*)
from Carta;

select idFuncionarioEntrega, sum(idCategoria)
from Carta
group by idFuncionarioEntrega;

select idSede, min(idSessao), Count(*)
from Sessao_Carta
group by idSede;

select idSede, avg(idDepartamento)
from Trabalha
group by idSede
having Count(*) > 2;


select Numero, Nome, Endereco, Cidade, Estado
from Remetente natural join Carta;

select Nome, Categoria.Numero, Descricao, Carta.Numero, DataEntregaFuncionario
from (Categoria join Carta on Categoria.Numero = idCategoria) join Funcionario on CPF = idFuncionarioRecebe
where Carta.Numero > 2000;

select Carta.Numero, CPF, Nome, idDepartamento, Cargo
from ((Sessao_Carta natural join Carta) join Funcionario on idFuncionarioEntrega = CPF) natural join Trabalha
where idSede = 50 and idSessao = 34;
