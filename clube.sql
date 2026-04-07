create schema CLUBE_DO_LIVRO;
create table livros (
id_livro int not null,
nome_livro varchar (100) not null,
autoria varchar (100) not null,
editora varchar (100) not null,
categoria varchar (100) not null,
preco decimal (5,2) not null,

primary key (id_livro)
);

CREATE TABLE estoque (
    id_livro INT NOT NULL,
    qtd_estoque INT NOT NULL,
    primary key (id_livro)
);

CREATE TABLE vendas (
    id_pedido INT NOT NULL,
    id_vendedor INT NOT NULL,
    id_livro INT NOT NULL,
    qtd_vendida INT NOT NULL,
    data_venda DATE NOT NULL,
    PRIMARY KEY (id_vendedor, id_pedido)
);

CREATE TABLE vendedores (
    id_vendedor INT NOT NULL,
    nome_vendedor VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_vendedor)
);

ALTER TABLE estoque ADD CONSTRAINT fk_estoque_livro
foreign key (id_livro) references livros (id_livro);
ON DELETE NO ACTION
ON UPDATE NO ACTION;