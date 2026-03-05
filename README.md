# Projeto de Análise de E-commerce com SQL e Power BI

Este projeto consiste em uma análise completa de dados de um e-commerce, utilizando **SQL** para tratamento e agregação dos dados e **Power BI** para criação do dashboard interativo. O objetivo é gerar insights sobre faturamento, clientes, produtos e logística da loja.

---

## Funcionalidades

- Análise de **faturamento total**, **ticket médio** e **faturamento por categoria**.  
- Identificação de **produtos mais vendidos**, **produtos com prejuízo** e **clientes mais valiosos**.  
- Monitoramento de **logística**, incluindo **tempo médio de entrega** e **métodos de envio mais utilizados**.  
- Visualizações interativas e filtráveis no Power BI para facilitar a interpretação dos dados.

---

## Estrutura do Dashboard Power BI

O dashboard foi dividido em três páginas principais, cada uma com foco em diferentes aspectos do e-commerce:

1. **Página 1 – Visão Geral**
   - **Faturamento total**: Total acumulado de vendas.  
   - **Ticket médio**: Valor médio por pedido.  
   - **Faturamento por categoria**: Comparação de desempenho entre categorias de produtos.  
   - **Faturamento por estado**: Visualização geográfica do faturamento por estado.  

2. **Página 2 – Produtos e Clientes**
   - **Total de clientes**: Quantidade distinta de clientes que compraram na loja.  
   - **Top 10 produtos**: Produtos mais vendidos em faturamento.  
   - **Top 10 produtos com prejuízo**: Produtos com maior prejuízo, ordenados do maior prejuízo ao menor.  
   - **Top 10 clientes por faturamento**: Clientes que geraram maior receita para a loja.  

3. **Página 3 – Logística**
   - **Relação desconto x lucro**: Visualização de como os descontos impactam o lucro médio das vendas.  
   - **Métodos de envio mais utilizados (Ship Mode)**: Ranking dos métodos de envio mais frequentes.  
   - **Tempo médio de entrega**: Média de dias entre a data do pedido e a data de envio, mostrando eficiência logística.

---

## Como utilizar este projeto

1. **Clonar o repositório**
git clone https://github.com/carloshenrique938215/ecommerce-analytics-dashboard.git

2. **Abrir o Power BI**

- Abrir o arquivo `.pbix` presente no repositório.  
- Certificar-se de que todas as fontes de dados (CSV ou banco de dados SQL) estão acessíveis no mesmo caminho ou ajustar as conexões.

3. **Explorar o dashboard**

- Filtrar os gráficos por categoria, cliente, produto ou período.  
- Analisar insights a partir das métricas calculadas como faturamento, ticket médio, lucro e tempo médio de entrega.

---

## Tecnologias Utilizadas

- **SQL**: Tratamento, normalização e agregação de dados.  
- **Power BI**: Criação do dashboard interativo.  
- **CSV**: Arquivos de dados originais do e-commerce.

---

## Autor

**Carlos Henrique**  
Estudante de Análise e Desenvolvimento de Sistemas e aspirante a Analista de Dados.  
LinkedIn: [seu-linkedin](https://www.linkedin.com/in/seu-perfil)  
GitHub: [seu-usuario](https://github.com/seu-usuario)

---

## Observações

- Este projeto é um exemplo de análise prática para portfólio.  
- Todos os cálculos e medidas (faturamento total, ticket médio, lucro por produto, etc.) foram realizados com SQL e integrados no Power BI para visualização.