PROMPT CREATE OR REPLACE VIEW vw_tsetup_leito
CREATE OR REPLACE VIEW vw_tsetup_leito (
  cd_leito,
  unidade_internacao,
  ds_enfermaria,
  ds_leito,
  cd_atendimento_saiu,
  data_saida_anterior,
  cd_atendimento_entrou,
  data_entrada_proximo,
  tempo_setup_minutos,
  tempo_setup_horas,
  faixa_setup,
  data_competencia
) AS
SELECT
    -- Dimens?es do Leito
    l.cd_leito,
    unid.ds_unid_int AS unidade_internacao,
    l.ds_enfermaria,
    l.ds_leito,
    -- Dados do Paciente que SAIU (Gerou a vaga)
    hist.cd_atendimento_saiu,
    TO_CHAR(hist.dt_saida_ant, 'DD/MM/YYYY HH24:MI') AS data_saida_anterior,
    -- Dados do Paciente que ENTROU (Ocupou a vaga)
    hist.cd_atendimento_entrou,
    TO_CHAR(hist.dt_entrada_prox, 'DD/MM/YYYY HH24:MI') AS data_entrada_proximo,
    -- C?LCULO DO SETUP (Em Minutos)
    ROUND((hist.dt_entrada_prox - hist.dt_saida_ant) * 1440, 0) AS tempo_setup_minutos,
    ROUND((hist.dt_entrada_prox - hist.dt_saida_ant) * 24, 0) AS tempo_setup_horas,
    -- Faixa de Tempo (Para categoriza??o no BI se quiser)
    CASE
        WHEN (hist.dt_entrada_prox - hist.dt_saida_ant) * 1440 < 60 THEN 'Ate 1h'
        WHEN (hist.dt_entrada_prox - hist.dt_saida_ant) * 1440 BETWEEN 60 AND 120 THEN '1h a 2h'
        WHEN (hist.dt_entrada_prox - hist.dt_saida_ant) * 1440 BETWEEN 121 AND 360 THEN '2h a 6h'
        ELSE 'Acima de 6h'
    END AS faixa_setup,
    -- Data de Refer?ncia (usar a data da sa?da para filtrar compet?ncia/m?s)
    TRUNC(hist.dt_saida_ant) AS data_competencia
FROM (
    SELECT
        m.cd_leito,
        m.cd_atendimento AS cd_atendimento_saiu,
        m.hr_lib_mov AS dt_saida_ant,
        -- A fun??o LEAD olha para a PR?XIMA linha da parti??o (mesmo leito), ordenada por data
        LEAD(m.hr_mov_int) OVER (PARTITION BY m.cd_leito ORDER BY m.hr_mov_int) AS dt_entrada_prox,
        LEAD(m.cd_atendimento) OVER (PARTITION BY m.cd_leito ORDER BY m.hr_mov_int) AS cd_atendimento_entrou
    FROM dbamv.mov_int m
    WHERE m.hr_lib_mov IS NOT NULL -- Pega apenas movimenta??es que j? encerraram (leito foi liberado)
      -- Filtro de seguran?a para n?o pegar dados de 1900
      AND m.hr_mov_int >= ADD_MONTHS(SYSDATE, -12)
) hist
JOIN dbamv.leito l ON l.cd_leito = hist.cd_leito
JOIN dbamv.unid_int unid ON unid.cd_unid_int = l.cd_unid_int
WHERE
  l.sn_extra <> 'S'
  AND l.dt_desativacao IS NULL
  AND hist.dt_entrada_prox IS NOT NULL -- Remove a ?ltima movimenta??o (que ainda n?o tem pr?ximo paciente)
  AND hist.dt_entrada_prox > hist.dt_saida_ant -- Remove erros de cadastro (entrada antes da sa?da)
  -- Exemplo de Filtro de data (Pode remover se for levar tudo pro Power BI)
  -- AND hist.dt_saida_ant BETWEEN TO_DATE('01/11/2025','DD/MM/YYYY') AND TO_DATE('30/11/2025','DD/MM/YYYY')
ORDER BY unid.ds_unid_int, l.ds_leito, hist.dt_saida_ant DESC
/

GRANT SELECT ON vw_tsetup_leito TO bimaice;
