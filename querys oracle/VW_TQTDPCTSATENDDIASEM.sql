PROMPT CREATE OR REPLACE VIEW vw_tqtdpctsatenddiasem
CREATE OR REPLACE VIEW vw_tqtdpctsatenddiasem (
  data_referencia,
  dia_semana_numero,
  dia_semana_nome,
  total_pacientes
) AS
SELECT
    TRUNC(a.dt_atendimento) AS data_referencia,
    TO_CHAR(a.dt_atendimento, 'D') AS dia_semana_numero,
    TRIM(TO_CHAR(a.dt_atendimento, 'DAY', 'NLS_DATE_LANGUAGE=PORTUGUESE')) AS dia_semana_nome,
    -- Mantemos a contagem por dia. A soma total deve ser feita no SELECT final.
    COUNT(a.cd_paciente) AS total_pacientes
FROM
    dbamv.atendime a
WHERE
    a.cd_ori_ate IN ('5', '11')       -- Filtros fixos de Origem
    AND a.cd_convenio IN ('2')   -- Filtros fixos de Conv?nio
    AND a.tp_atendimento = 'U'        -- Apenas Urg?ncia
GROUP BY
    TRUNC(a.dt_atendimento),
    TO_CHAR(a.dt_atendimento, 'D'),
    TO_CHAR(a.dt_atendimento, 'DAY', 'NLS_DATE_LANGUAGE=PORTUGUESE')
/

GRANT SELECT ON vw_tqtdpctsatenddiasem TO bimaice;
