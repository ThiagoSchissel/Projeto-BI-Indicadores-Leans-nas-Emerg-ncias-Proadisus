# Projeto-BI-Indicadores-Leans-nas-Emergências-Proadisus
Projeto BI: Indicadores Leans na Emergência 🏥
Repositório contendo a arquitetura de dados desenvolvida para o monitoramento de indicadores hospitalares em tempo real. O projeto integra dados do ERP Soul MV (Oracle) em um Data Warehouse local (PostgreSQL) para visualização no Power BI.

🚀 Arquitetura Técnica
Source: Oracle Database (ERP Soul MV).

ETL/Integration: Replicação via Foreign Data Wrapper (FDW) e persistência de tabelas físicas para performance.

Data Warehouse: PostgreSQL (Arquitetura de Views e Índices B-Tree).

Visualização: Power BI (Medidas DAX avançadas e Modelagem Star Schema).

🛠️ Destaques do Desenvolvimento SQL
Cálculo de Setup de Leito: Uso de LEAD/OVER para identificar tempos de vacância entre internações.

Otimização: Criação de índices estratégicos em campos de data e atendimento no Postgres para reduzir o tempo de refresh do BI.

Inteligência de Tempo: Geração de calendários dinâmicos via CTEs para análise de densidade por hora e dia da semana.
