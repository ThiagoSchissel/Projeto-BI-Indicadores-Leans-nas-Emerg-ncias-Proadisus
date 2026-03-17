PROMPT CREATE OR REPLACE VIEW vw_tqtdpcthr
CREATE OR REPLACE VIEW vw_tqtdpcthr (
  dt_referencia,
  hora,
  qtd_pacientes_total
) AS
WITH
-- CTE 1: Define o range din?mico
parametros AS (
  SELECT
    TRUNC(ADD_MONTHS(SYSDATE, -12), 'RR') AS dt_inicio, -- Resulta em 01/01/2025
    TRUNC(SYSDATE)                        AS dt_fim     -- Hoje
  FROM dual
),
-- CTE 2: Gera o calend?rio
dias AS (
  SELECT p.dt_inicio + (LEVEL - 1) AS dia
  FROM parametros p
  CONNECT BY (p.dt_inicio + (LEVEL - 1)) <= p.dt_fim
),
-- CTE 3: Gera as 24 horas
horas AS (
  SELECT (LEVEL - 1) AS hora
  FROM dual
  CONNECT BY LEVEL <= 24
),
-- CTE 4: Pr?-agrega os dados
pacientes_agg AS (
  SELECT
    TRUNC(a.dt_atendimento) AS dia_atendimento,
    TO_NUMBER(TO_CHAR(a.hr_atendimento, 'HH24')) AS hora_atendimento,
    COUNT(a.cd_paciente) AS qtd_pacientes
  FROM dbamv.atendime a, parametros p
  WHERE
    a.dt_atendimento >= p.dt_inicio
    AND a.dt_atendimento < p.dt_fim + 1
    AND a.cd_ori_ate IN ('5', '11') -- Emerg?ncia/Ambulat?rio
    AND a.cd_convenio IN ('2')      -- Conv?nio espec?fico
    AND a.tp_atendimento = 'U'      -- Urg?ncia
    AND a.hr_atendimento IS NOT NULL
  GROUP BY
    TRUNC(a.dt_atendimento),
    TO_NUMBER(TO_CHAR(a.hr_atendimento, 'HH24'))
)
-- Consulta Final Ajustada
SELECT
  d.dia AS dt_referencia,
  LPAD(h.hora, 2, '0') || ':00' AS hora,
  SUM(NVL(agg.qtd_pacientes, 0)) AS qtd_pacientes_total -- SOMA aqui
FROM dias d
CROSS JOIN horas h
LEFT JOIN pacientes_agg agg
  ON agg.dia_atendimento = d.dia
 AND agg.hora_atendimento = h.hora
GROUP BY d.dia,h.hora -- AGRUPA apenas pela hora
ORDER BY h.hora
/

GRANT SELECT ON vw_tqtdpcthr TO bimaice;
