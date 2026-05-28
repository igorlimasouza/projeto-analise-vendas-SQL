-- =================================================
-- PROJETO: ANÁLISE DE VENDAS COM SQL
-- Desemvolvido por: Igor Lima
-- Objetivo:
-- Explorar uma base de vendas utilizando
-- PostgreeSQL para geração de KPIs e insights
-- =================================================


-- =================================================
-- FATURAMENTO TOTAL
-- =================================================
SELECT 
	TO_CHAR(
	SUM(valor_total),
	'L999G999G999D99'
	) AS faturamento_total
	
FROM vendas;


-- =================================================
-- TICKET MÉDIO
-- =================================================
SELECT 
	TO_CHAR(
		SUM(valor_total),
		'L999G999G999D99'
	) AS total_faturamento,
	
	COUNT(DISTINCT id_venda) AS total_pedidos,
	TO_CHAR(
		ROUND(
		SUM(valor_total) / COUNT(DISTINCT id_venda), 2
		), 
	'L999G999G999D99'
	) AS ticket_medio
	 
FROM vendas;

-- =================================================
-- MÉDIA DE FATURAMENTO MENSAL
-- Objetivo: Analisar a performance mensal das 
-- vendas e identificar possíveis padrões de 
-- sazonalidade no faturamento.
-- =================================================
SELECT 
	TO_CHAR(
        SUM(valor_total),
        'L999G999G999D99'
    ) AS faturamento_total,
	
	COUNT (DISTINCT DATE_TRUNC('month', data_venda)) AS total_meses,

	TO_CHAR(
        ROUND(
            SUM(valor_total) / COUNT(DISTINCT DATE_TRUNC('month', data_venda)), 2
        ),
        'L999G999G999D99'
    ) AS media_faturamento_mensal
FROM vendas;

-- =================================================
-- QUANTIDADE DE VENDAS POR MÊS
-- Objetivo: Identificar o meses com mais receita
-- e os meses com menos receita.
-- =================================================
SELECT 
	EXTRACT(MONTH FROM data_venda) AS mes,
	COUNT(DISTINCT id_venda) AS total_vendas
FROM vendas
GROUP BY mes
ORDER BY total_vendas DESC;


-- =================================================
-- TOP 10 - CLIENTES
-- Objetivo: Identificar os clientes que mais
-- geraram receita.
-- =================================================	
SELECT 
    nome_cliente,
    COUNT(*) AS total_compras,
    TO_CHAR(
        SUM(valor_total),
        'L999G999G999D99'
    ) AS valor_gasto

FROM vendas
GROUP BY nome_cliente
ORDER BY valor_gasto DESC
LIMIT 10;


-- =================================================
-- TOP 10 - PRODUTOS
-- Objetivo: Identificar os produtos que mais
-- faturam.
-- =================================================	
SELECT 
    produto,
    TO_CHAR(
        SUM(valor_total),
        'L999G999G999D99'
    ) AS faturamento

FROM vendas
GROUP BY produto
ORDER BY faturamento DESC
LIMIT 10;


