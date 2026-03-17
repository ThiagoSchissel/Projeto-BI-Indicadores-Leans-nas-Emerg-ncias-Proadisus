PROMPT CREATE OR REPLACE VIEW vw_ttmpentrealtas
CREATE OR REPLACE VIEW vw_ttmpentrealtas (
  dt_atendimento,
  cd_atendimento,
  hr_alta_medica,
  hr_alta,
  ds_unid_int,
  tempo_em_minutos
) AS
SELECT
  a.dt_atendimento,
  a.cd_atendimento,
  a.hr_alta_medica,
  a.hr_alta,
  ui.ds_unid_int,
  -- (Data_Fim - Data_In?cio) resulta em dias.
  -- Multiplicamos por 1440 (24 horas * 60 minutos) para obter os minutos.
  -- Adicionado CASE para tratar tempos negativos:
  -- Se a alta efetiva for ANTES da alta m?dica, retorna 0.
  -- Caso contr?rio, calcula a diferen?a.
  CASE
    WHEN a.hr_alta < a.hr_alta_medica THEN 0
    ELSE ROUND((a.hr_alta - a.hr_alta_medica) * 1440)
  END AS tempo_em_minutos
FROM
  atendime a
  JOIN leito l ON l.cd_leito = a.cd_leito
  JOIN unid_int ui on ui.cd_unid_int = l.cd_unid_int
WHERE
  a.tp_atendimento = 'I'
  -- Garante que o c?lculo s? ocorra se ambas as datas existirem
  AND a.hr_alta IS NOT NULL
  AND a.hr_alta_medica IS NOT NULL
/

GRANT SELECT ON vw_ttmpentrealtas TO bimaice;
