PROMPT CREATE OR REPLACE VIEW vw_ttmppermpa
CREATE OR REPLACE VIEW vw_ttmppermpa (
  cd_atendimento,
  cd_paciente,
  nm_paciente,
  hr_atendimento,
  hr_alta,
  tempo_permanencia_formatado,
  minutos_permanencia,
  status_situacao
) AS
SELECT
    a.cd_atendimento,
    a.cd_paciente,
    p.nm_paciente,
    a.hr_atendimento,
    -- CORRE??O: Removido o par?ntese extra no in?cio e mantido o c?lculo matem?tico
    TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta)) AS hr_alta,
    -- C?lculo de Perman?ncia Formatado
    CASE
        WHEN a.hr_alta IS NOT NULL THEN
            -- Alta Realizada
            TRUNC(((TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta))) - a.hr_atendimento) * 24) || 'h ' ||
            TRUNC(MOD(((TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta))) - a.hr_atendimento) * 1440, 60)) || 'm'
        ELSE
            -- Em Aberto (Comparando com SYSDATE)
            TRUNC((SYSDATE - a.hr_atendimento) * 24) || 'h ' ||
            TRUNC(MOD((SYSDATE - a.hr_atendimento) * 1440, 60)) || 'm (Em aberto)'
    END AS tempo_permanencia_formatado,
    -- Minutos Absolutos (Para BI/C?lculos)
    (NVL((TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta))), SYSDATE) - a.hr_atendimento) * 1440 AS minutos_permanencia,
    -- Status da Situa??o
    CASE
        WHEN a.hr_alta IS NOT NULL THEN 'Fechado'
        WHEN a.hr_alta IS NULL AND (SYSDATE - a.hr_atendimento) < 1 THEN 'Em Aberto Atual'
        WHEN a.hr_alta IS NULL AND (SYSDATE - a.hr_atendimento) >= 1 THEN 'Em Aberto Critico (>24h)'
    END AS status_situacao
FROM atendime a
JOIN paciente p ON a.cd_paciente = p.cd_paciente
WHERE a.cd_convenio = 2
  AND a.cd_ori_ate IN (5, 11)
  AND a.tp_atendimento = 'U'
  -- Filtro de Per?odo (Ajuste as datas conforme necessidade)
 /* AND a.hr_atendimento BETWEEN TO_DATE('01/11/2025 00:00', 'DD/MM/YYYY HH24:MI')
                           AND TO_DATE('30/11/2025 23:59', 'DD/MM/YYYY HH24:MI')  */
ORDER BY a.hr_atendimento ASC
/

GRANT SELECT ON vw_ttmppermpa TO bimaice;
