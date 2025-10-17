create database estoque;
use estoque;

create table vendas(
	id_produtos int primary key auto_increment,
    produtos varchar(50) not null,
    quantidade integer not null,
    preco double not null
);

insert into vendas(produtos, quantidade, preco)
values ("Produto A", 10, 19.99),
("Produto B", 5, 29.99),
("Produto C", 8, 19.99),
("Produto A", 15, 39.99),
("Produto B", 12, 29.99),
("Produto C", 7, 39.99);

select * from vendas;

#contar quantas vendas COUNT
select count(*) as total_vendas 
from vendas;

#somar o total de produtos vendidos SUM
select sum(quantidade) as total_vendas_produtos
from vendas;

#media de preco dos produtos AVG
select avg(preco) as preco_medio
from vendas;

#menor preco de produto MIN
select min(preco) as menor_preco
from vendas;

#maior preco de produtos MAX
select max(preco) as maior_preco
from vendas;

#utilizando a funcao agrupar GROUP BY + COUNT
select produtos, count(*) as total_venda
from vendas
group by produtos;

select * from vendas;

#GROUP BY + SUM
select produtos, sum(quantidade) as total_produtos_vendidos
from vendas
group by produtos;

#GROUP BY + AVG
select produtos, avg(preco) as precos_medio
from vendas
group by produtos;

#GROUP BY + MIN
select produtos, min(preco) as menor_preco
from vendas
group by produtos;

#GROUP BY + MAX
select produtos, max(preco) as maior_preco
from vendas
group by produtos;

#GROUP BY + HAVING
select produtos, sum(quantidade) as total_quantidade
from vendas
group by produtos
having total_quantidade > 18;

#ORDER BY organiza a coluna maior e menor preco
select * from vendas
order by preco asc;

select * from vendas
order by preco desc;

#LIMIT
select * from vendas
limit 3;

#SUB CONSULTA
select produtos, preco,
	(select max(preco) from vendas) as maior_preco
from vendas;

select produtos, preco
from vendas
where preco > (select avg(preco) from vendas);



