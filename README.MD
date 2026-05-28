# 📊 Análise de Dados com SQL — Vendas

## 📌 Sobre o Projeto

Projeto de análise de dados desenvolvido utilizando SQL com foco em exploração de métricas de vendas e geração de insights estratégicos.

A análise foi realizada a partir de uma base de dados de faturamento extraído do Kaggle contendo informações de pedidos, produtos, categorias e valores de venda.

---

## 🎯 Objetivos da Análise

- Analisar o faturamento total
- Identificar produtos mais vendidos
- Calcular ticket médio
- Avaliar desempenho mensal
- Gerar KPIs estratégicos
- Praticar consultas SQL aplicadas à análise de dados

---

## 🛠️ Tecnologias Utilizadas

- PostgreeSQL
- SQL
- CSV
- VS Code

---

## 📂 Estrutura da Base de Dados

A base contém informações sobre:

- ID do pedido
- Produtos
- Categorias
- Quantidade vendida
- Valor total
- Datas de venda

---

## 📈 KPIs Desenvolvidos

- 💰 Faturamento Total
- 🛒 Quantidade de Pedidos
- 📦 Produtos Vendidos
- 📊 Ticket Médio
- 📅 Média de Faturamento Mensal

---

## 🔎 Consultas SQL Desenvolvidas

### Faturamento Total

```sql
SELECT 
	TO_CHAR(
	SUM(valor_total),
	'L999G999G999D99'
	) AS faturamento_total
	
FROM vendas;
```

### Ticket Medio

```sql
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
```

### Media faturamento Mensal 

```sql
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
```

### Quantidade de Vendas por mês

```sql
SELECT 
	EXTRACT(MONTH FROM data_venda) AS mes,
	COUNT(DISTINCT id_venda) AS total_vendas
FROM vendas
GROUP BY mes
ORDER BY total_vendas DESC;
```

### Top 10 - Clientes

```sql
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
```

### Top 10 - Produtos

```sql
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
```



### 🧠 Principais Aprendizados

- Importação e tratamento de dados CSV
- Criação de métricas de negócio
- Uso de funções agregadas
- Agrupamentos com GROUP BY
- Construção de KPIs analíticos
- Organização de consultas SQL


### 🚀 Como Executar o Projeto

- Criar o banco de dados no PostgreeSQL
- Importar o arquivo CSV
- Executar as consultas SQL





### 👨‍💻 Autor

Igor Lima