drop schema aluno_biblioteca;
create schema aluno_biblioteca;

use aluno_biblioteca;

create table Assunto (
   codAssunto int Primary key,
   descricao varchar(50)
);

create table Editora (
   codEditora int Primary key,
   nome varchar(50) not null
);

create table Autor (
   codAutor int Primary key,
   nome varchar(50) not null
);

create table Livro (
   codLivro int Primary key,
   titulo varchar(50) not null,
   edicao int,
   ano date,
   codEditora int,
   foreign key (codEditora) references Editora(codEditora)
);

create table Escreve (
   codLivro int,
   codAutor int,
   primary key (codLivro, codAutor),
   foreign key (codLivro) references Livro(codLivro),
   foreign key (codAutor) references Autor(codAutor)
);

create table Trata (
   codLivro int,
   codAssunto int,
   primary key (codLivro, codAssunto),
   foreign key (codLivro) references Livro(codLivro),
   foreign key (codAssunto) references Assunto(codAssunto)
);

create table Exemplar (
   codLivro int,
   nro int,
   primary key (codLivro, nro),
   foreign key (codLivro) references Livro(codLivro)
);

create table Pessoa (
   CPF varchar(15) primary key,
   RG varchar(15) not null unique,
   fone varchar(15),
   tipo int,
   titulacao varchar(30),
   RA int
);

create table Emprestimo (
   codEmp int primary key,
   dataEmp date,
   CPF varchar(15),
   foreign key (CPF) references Pessoa(CPF)
);

create table Participa (
   codEmp int,
   codLivro int,
   nro int,
   primary key (codEmp, codLivro, nro),
   foreign key (codLivro, nro) references Exemplar(codLivro,nro)
);


#############################

insert into Assunto values (1, 'romance');
insert into Assunto values (2, 'drama');

insert into Autor values (1, 'Hugo Pires');

insert into Editora values (1, 'Atica');

insert into Livro values (1, 'A cabana', 1, '2023-12-19', 1);

-- livro e assunto
insert into Trata values (1, 1);

-- livro, nro
insert into Exemplar values (1, 1);
insert into Exemplar values (1, 2);

-- erro
insert into Exemplar values (2, 2);

insert into Pessoa values (12345, 29354, null, 1, 'doutorado', null);

insert into Emprestimo values (1, '2024-10-28', 12345);

-- emprestimo, livro, exemplar
insert into Participa values (1, 1, 1);

##############################

select * from Assunto;

select * from Autor;

select * from Editora;

select * from Emprestimo;

select * from Escreve;

select * from Exemplar;

select * from Livro;

select * from Participa;

select * from Pessoa;

select * from Trata;

select *
from (Livro join Exemplar on Livro.codLivro = Exemplar.codLivro);

select Emprestimo.codEmp, Emprestimo.CPF, Participa.codLivro, Participa.nro
from (Emprestimo join Participa on Emprestimo.codEmp = Participa.codEmp);   

select Emprestimo.codEmp, Emprestimo.CPF, Participa.codLivro, Livro.titulo
from ((Emprestimo join Participa on Emprestimo.codEmp = Participa.codEmp)   
join Livro on Participa.codLivro = Livro.codLivro); 
