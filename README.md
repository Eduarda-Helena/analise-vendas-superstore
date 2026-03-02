# 📊 Análise de Vendas – Superstore (Excel + MySQL)

## Sobre o projeto
Este projeto tem como objetivo realizar uma análise dos dados de vendas utilizando o dataset público **Superstore**.  
A análise foi desenvolvida com foco na identificação de padrões de lucratividade, eficiência regional, desempenho por categoria e impacto de estratégias de desconto.

O projeto foi realizado utilizando **Excel e MySQL (DBeaver)**, com validação dos resultados entre as duas ferramentas para garantir consistência nas análises.

---

## Tecnologias utilizadas
- Microsoft Excel  
- MySQL  
- DBeaver  
- Tabelas dinâmicas  
- SQL  
- Limpeza e tratamento de dados  
- Visualização de dados  

---

## Tratamento e qualidade dos dados
Durante o desenvolvimento, foram identificados alguns problemas na base:
- Datas em formato americano que não foram reconhecidas pelo Excel em português  
- Algumas datas importadas como texto  
- Valores de lucro inconsistentes, com números extremamente negativos ou superiores ao valor de vendas  

Para resolver esses problemas:
- Foi criada a coluna **Order Date_Adjuste** para padronização das datas  
- As datas também foram ajustadas no MySQL  
- Foi criada a coluna **Adjusted Profit** no Excel  
- No MySQL, foi criada a coluna **profit_valid** para validação dos cálculos  
- Foram utilizadas funções como **COALESCE** para evitar erros em agregações  

Esses ajustes garantiram consistência entre os resultados do Excel e do banco de dados.

---

## KPIs analisados
- Receita total  
- Lucro total  
- Margem de lucro  
- Ticket médio  
- Volume de vendas  
- Total de pedidos  
- Crescimento mensal da receita  

---

## Dashboard
![Dashboard](Imagens/Dashboard_01.png)

![Dashboard](Imagens/Dashboard_02.png)

---

## Principais análises

### Categoria
Os itens de escritório apresentam maior volume de vendas, porém a categoria **Technology** é a principal responsável pela geração de lucro.  
Isso indica que produtos de maior valor agregado têm maior impacto na rentabilidade.

![Desempenho por categoria](Imagens/DesempenhoPorCategoria.png)

---

### Região
A região **West** apresentou melhor desempenho geral.  
A região **Central**, apesar do alto volume, apresentou menor rentabilidade.  
A região **South** demonstrou maior eficiência comparada à Central.

Isso mostra a importância de avaliar não apenas o volume, mas também a margem.

---

### Descontos
A análise mostrou que não existe uma relação linear entre desconto e lucro.  
Foram encontrados casos em que descontos baixos geraram prejuízo e descontos mais altos mantiveram lucro positivo.

Isso indica que o desconto isolado não é o principal fator de lucratividade.

![Impacto do desconto](Imagens/ImpactoDesconto.png)

---

### Análise temporal
Foi observada uma tendência de crescimento ao longo do tempo, com variações mensais relevantes e possível comportamento sazonal.  
Também foram identificados meses com prejuízo, reforçando a importância do monitoramento contínuo.

---

## Conclusões
O projeto mostrou que a análise de dados pode apoiar decisões estratégicas, como:
- Priorizar produtos com maior margem  
- Desenvolver estratégias específicas por região  
- Utilizar descontos de forma mais eficiente  
- Garantir qualidade e confiabilidade dos dados
