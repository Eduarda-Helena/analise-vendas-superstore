/* ==========================================================
   PROJETO: Análise de Vendas - Superstore
   BANCO: analise_vendas
   TABELA: superstore_sales
   ========================================================== */

use analise_vendas;

/* ==========================================================
   0) CHECKS RÁPIDOS
   ========================================================== */
-- Quantidade de linhas
-- SELECT COUNT(*) AS linhas FROM superstore_sales;

-- Datas min/max
-- SELECT MIN(`Order Date`) AS min_data, MAX(`Order Date`) AS max_data FROM superstore_sales;

/* ==========================================================
   1) KPIs GERAIS - QUERY (validação)
   ========================================================== */
--	select 
--		sum(Sales) as Receita_Total, 
--		sum(coalesce(profit_valid, 0)) as Lucro_Total, 
--		sum(Quantity) as Quantidade_Total_Vendida,
--		count(distinct `Order ID`) as Total_Pedidos,
--		sum(Sales) / count(distinct `Order ID`) * 1.0 as Ticket_médio, 
--		sum(coalesce(profit_valid, 0)) / nullif(sum(Sales), 0) * 100 as Margem_de_Lucro 
--		from superstore_sales;

/* ==========================================================
   2) ANÁLISE POR CATEGORIA - QUERY (validação)
   ========================================================== */
--	select 
--		Category as Categoria,
--		sum(Sales) as Receita,
--		sum(coalesce(profit_valid, 0)) as Lucro,
--		sum(Quantity) as Quantidade,
--		sum(coalesce(profit_valid, 0)) / nullif(sum(Sales), 0) * 100 as Margem_de_Lucro
--	from superstore_sales
--	group by Categoria;

/* ==========================================================
   3) ANÁLISE POR REGIÃO - QUERY (validação)
   ========================================================== */
--	select 
--		region as Região,
--		sum(Quantity) as Quantidade,
--		sum(Sales) as Receita,
--		sum(coalesce(profit_valid, 0)) as Lucro,
--		sum(coalesce(profit_valid, 0)) / nullif (sum(sales), 0) * 100 as Margem_de_Lucro
--	from superstore_sales
--	group by Região;

/* ==========================================================
   4) IMPACTO DO DESCONTO - QUERY (validação)
   ========================================================== */
--	select 
--		case 
--			when Discount = 0 then 'Sem Desconto'
--			when Discount <= 0.20 then 'Desconto Baixo'
--			when Discount <= 0.50 then 'Desconto Medio'
--			else 'Desconto Alto'
--		end as Faixa_de_Desconto,
--		avg(coalesce(profit_valid, 0)) as Lucro_Medio,
--		sum(Quantity) as Volume,
--		sum(Sales) as Receita
--	from superstore_sales
--	group by 
--		case 
--			when Discount = 0 then 'Sem Desconto'
--			when Discount <= 0.20 then 'Desconto Baixo'
--			when Discount <= 0.50 then 'Desconto Medio'
--			else 'Desconto Alto'
--		end

/* ==========================================================
   5) PRODUTOS - QUERIES (resultado final)
   ========================================================== */
-- Top 20 mais lucrativos
--	select
--		`Product Name` as Nome,
--		sum(coalesce(profit_valid, 0)) as Lucro
--	from superstore_sales
--	group by `Product Name`
--	order by Lucro desc
--	limit 20;

-- Top 20 mais vendidos (volume)
--	select
--		`Product Name` as Nome,
--		sum(Quantity) as Quantidade
--	from superstore_sales
--	group by `Product Name`
--	order by Quantidade desc
--	limit 20;

-- Top 20 com prejuízo (lucro < 0)
-- select 
--		`Product Name` as Nome,
--		sum(Sales) as Receita,
--		sum(coalesce(profit_valid, 0)) as Lucro,
--		sum(Quantity) as Quantidade
--	from superstore_sales
--	group by `Product Name`
--	having sum(coalesce(profit_valid, 0)) < 0
--	order by Lucro asc
--	limit 20;

/* ==========================================================
   6) CLIENTES - QUERIES (resultado final)
   ========================================================== */
-- Top 20 clientes por receita (com ID + Nome)
--	select
--		`Customer ID` as ID_Clientes,
--		max(`Customer Name`) as Nome_Clientes,
--		sum(Sales) as Receita
--	from superstore_sales
--	group by ID_Clientes
--	order by Receita desc
--	limit 20;

-- Top 20 clientes por lucro (com ID + Nome)
--	select
--		`Customer ID` as ID_Clientes,
--		max(`Customer Name`) as Nome_Clientes,
--		sum(coalesce(profit_valid, 0)) as Lucro
--	from superstore_sales
--	group by ID_Clientes
--	order by Lucro desc
--	limit 20;

-- Segmentos mais rentáveis (com margem)
--	select
--		segment,
--		sum(Sales) as Receita,
--		sum(coalesce(profit_valid, 0)) as Lucro,
--		sum(Quantity) as Quantidade,
--		sum(coalesce(profit_valid, 0)) / nullif(sum(Sales), 0) * 100 as Margem_de_Lucro
--	from superstore_sales 
--	group by segment
--	order by Lucro desc;

/* ==========================================================
   7) TEMPO - QUERIES (resultado final)
   ========================================================== */
-- Evolução mensal
--	select
--		date_format(`Order Date`, '%Y-%m') as Ano_Mes,
--		sum(Sales) as Receita,
--		sum(coalesce(profit_valid, 0)) as Lucro
--	from superstore_sales
--	where `Order Date` IS NOT NULL
--	group by Ano_Mes
--	order by Ano_Mes;

-- Melhor mês por receita
--	select
--		date_format(`Order Date`, '%Y-%m') as Ano_Mes,
--		sum(Sales) as Receita
--	from superstore_sales
--	where `Order Date` IS NOT NULL
--	group by Ano_Mes
--	order by Receita desc
--	limit 1;

-- Melhor ano por lucro
--	select
--		year(`Order Date`) as Ano,
--		sum(coalesce(profit_valid, 0)) as Lucro
--	from superstore_sales
--	where `Order Date` IS NOT NULL
--	group by Ano
--	order by Lucro desc
--	limit 1;
  
/* ==========================================================
   8) VIEWS (versão final e reutilizável)
   ========================================================== */
create or replace view vw_kpis_gerais as
select 
	sum(Sales) as Receita_Total, 
	sum(coalesce(profit_valid, 0)) as Lucro_Total, 
	sum(Quantity) as Quantidade_Total_Vendida,
	count(distinct `Order ID`) as Total_Pedidos,
	sum(Sales) / count(distinct `Order ID`) * 1.0 as Ticket_médio, 
	sum(coalesce(profit_valid, 0)) / nullif(sum(Sales), 0) * 100 as Margem_de_Lucro 
	from superstore_sales;

create or replace view vw_categoria_resumo as
select 
	category as Categoria,
	sum(Sales) as Receita,
	sum(coalesce(profit_valid, 0)) as Lucro,
	sum(Quantity) as Quantidade,
	sum(coalesce(profit_valid, 0)) / nullif(sum(Sales), 0) * 100 as Margem_de_Lucro
from superstore_sales
group by Categoria;

create or replace view vw_regiao_resumo as
select 
	region as Região,
	sum(Quantity) as Quantidade,
	sum(Sales) as Receita,
	sum(coalesce(profit_valid, 0)) as Lucro,
	sum(coalesce(profit_valid, 0)) / nullif (sum(sales), 0) * 100 as Margem_de_Lucro
from superstore_sales
group by Região;


create or replace view vw_desconto_faixa as
select 
	case 
		when Discount = 0 then 'Sem Desconto'
		when Discount <= 0.20 then 'Desconto Baixo'
		when Discount <= 0.50 then 'Desconto Medio'
		else 'Desconto Alto'
	end as Faixa_de_Desconto,
	avg(coalesce(profit_valid, 0)) as Lucro_Medio,
	sum(Quantity) as Volume,
	sum(Sales) as Receita
from superstore_sales
group by 
	case 
		when Discount = 0 then 'Sem Desconto'
		when Discount <= 0.20 then 'Desconto Baixo'
		when Discount <= 0.50 then 'Desconto Medio'
		else 'Desconto Alto'
	end;

create or replace view vw_tempo_mensal_mom as
with mensal as (
  select
    date_format(`Order Date`, '%Y-%m') as Ano_Mes,
    sum(Sales) AS Receita,
    sum(coalesce(profit_valid, 0)) as Lucro
  from superstore_sales
  where `Order Date` IS NOT NULL
  group by date_format(`Order Date`, '%Y-%m')
)
select
  Ano_Mes,
  Receita,
  Lucro,
  Receita - LAG(Receita) over (order by Ano_Mes) as Crescimento_Receita_Abs,
  ROUND(
    100 * (Receita - LAG(Receita) over (order by Ano_Mes))
    / NULLIF(LAG(Receita) over (order by Ano_Mes), 0),
    2
  ) as Crescimento_Receita_Pct
from mensal;

/* ==========================================================
   9) CONSULTAS USANDO AS VIEWS (como "painel" de saída)
   ========================================================== */

select * from vw_kpis_gerais;
select * from vw_categoria_resumo order by Lucro desc;
select * from vw_regiao_resumo order by Margem_de_Lucro desc;
select * from vw_desconto_faixa order by Lucro_Medio desc;
select * from vw_tempo_mensal_mom order by Ano_Mes;