PROMPT CREATE OR REPLACE VIEW vw_ttmppctv1
CREATE OR REPLACE VIEW vw_ttmppctv1 (
  status,
  cd_atendimento_urg,
  cd_paciente,
  nm_paciente,
  cd_meio_transporte,
  dh_emissao_senha,
  min_senha_atend,
  dh_entrada_urg,
  chamada_triagem,
  min_ate_triagem,
  hora_ate_triagem,
  hr_inicio_triagem,
  hr_fim_triagem,
  cor_triagem,
  min_duracao_triagem,
  hr_duracao_triagem,
  hr_inicio_cons_med_u,
  hr_fim_cons_med_u,
  cd_doc_cons_med,
  nm_med_atend_urg,
  min_cons_med,
  hr_cons_med,
  min_cons_med_fim_triagem,
  min_cons_med_inicio_atend,
  min_alta_cons_med,
  alta_prescrita,
  hr_alta_prescrita,
  min_duracao_ps_presc,
  hora_duracao_ps_presc,
  dh_alta_urg,
  min_duracao_ps,
  hora_duracao_ps,
  cd_atendimento_int,
  hr_inicio_internacao,
  hr_chegada_leito_fisico,
  tp_doc_aih,
  dh_geracao_aih,
  min_entrada_ate_decisao,
  min_decisao_internado,
  min_decisao_ate_int,
  min_porta_internacao,
  dias_duracao_internacao_ps,
  hr_alta_int,
  tmp_int
) AS
SELECT
    CASE
        WHEN i.cd_atendimento IS NOT NULL THEN 'INTERNADO'
        WHEN a.dt_alta IS NOT NULL AND doc.tp_documento IS NULL THEN 'URGENCIA FINALIZADO SEM SOLICITACAO DE INTERNACAO'
        WHEN a.dt_alta IS NOT NULL AND doc.tp_documento IS NOT NULL THEN 'URGENCIA FINALIZADO COM SOLICITACAO DE INTERNACAO'
        WHEN a.dt_alta IS NULL AND (SYSDATE - a.hr_atendimento) >= 1 THEN 'URGENCIA EM ABERTO >24h'
        WHEN i.cd_atendimento IS NULL AND a.dt_alta IS NULL AND (SYSDATE - a.hr_atendimento) < 1 THEN 'URGENCIA EM ABERTO'
    END AS status,
    a.cd_atendimento AS cd_atendimento_urg,
    a.cd_paciente,
    p.nm_paciente,
    a.CD_meio_transporte,
    ta.dh_pre_atendimento AS dh_emissao_senha,
    ROUND((a.hr_atendimento - ta.dh_pre_atendimento) * 1440, 2) AS min_senha_atend,
    a.hr_atendimento AS dh_entrada_urg,
    ta.dh_chamada_classificacao AS chamada_triagem,
    -- M?tricas de Triagem
    CASE
        WHEN ta.dh_pre_atendimento_fim IS NOT NULL THEN
             ROUND((ta.dh_chamada_classificacao - a.hr_atendimento) * 1440, 2)
        ELSE NULL
    END AS min_ate_triagem,
    CASE
        WHEN ta.dh_pre_atendimento_fim IS NOT NULL THEN
             ROUND((ta.dh_chamada_classificacao - a.hr_atendimento) * 24, 2)
        ELSE NULL
    END AS hora_ate_triagem,
    ta.dh_pre_atendimento AS hr_inicio_triagem,
    ta.dh_pre_atendimento_fim AS hr_fim_triagem,
    sr.nm_cor AS cor_triagem,
    CASE
        WHEN ta.dh_pre_atendimento_fim IS NOT NULL THEN
             ROUND((ta.dh_pre_atendimento_fim - ta.dh_chamada_classificacao) * 1440, 2)
        ELSE NULL
    END AS min_duracao_triagem,
    CASE
        WHEN ta.dh_pre_atendimento_fim IS NOT NULL THEN
             ROUND((ta.dh_pre_atendimento_fim - ta.dh_chamada_classificacao) * 24, 2)
        ELSE NULL
    END AS hr_duracao_triagem,
    -- Consulta M?dica
    TO_CHAR(cons_med.dh_criacao, 'DD/MM/YYYY HH24:MI:SS') AS hr_inicio_cons_med_u,
    TO_CHAR(cons_med.dh_fechamento, 'DD/MM/YYYY HH24:MI:SS') AS hr_fim_cons_med_u,
    cons_med.cd_documento_clinico AS cd_doc_cons_med,
    cons_med.nm_prestador AS nm_med_atend_urg,
    ROUND((cons_med.dh_fechamento - cons_med.dh_criacao) * 1440, 2) AS min_cons_med,
    ROUND((cons_med.dh_fechamento - cons_med.dh_criacao) * 24, 2) AS hr_cons_med,
    ROUND((cons_med.dh_criacao - ta.dh_pre_atendimento_fim) * 1440, 2) AS min_cons_med_fim_triagem,
    ROUND((cons_med.dh_criacao - a.hr_atendimento) * 1440, 2) AS min_cons_med_inicio_atend,
    ROUND((a.hr_alta - cons_med.dh_fechamento) * 1440, 2) AS min_alta_cons_med,
    -- Alta Prescrita (Subquery alta_med)
    alta_med.ds_tip_presc AS alta_prescrita,
    alta_med.dh_impressao AS hr_alta_prescrita,
    CASE
      WHEN alta_med.dh_impressao IS NOT NULL THEN
           TRUNC((NVL(alta_med.dh_impressao, SYSDATE) - a.hr_atendimento) * 1440, 0)
    END AS min_duracao_ps_presc,
    CASE
      WHEN alta_med.dh_impressao IS NOT NULL THEN
           TRUNC((NVL(alta_med.dh_impressao, SYSDATE) - a.hr_atendimento) * 24, 2)
    END AS hora_duracao_ps_presc,
    -- Dura??o PS (Sist?mica)
    TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta)) AS dh_alta_urg,
    TRUNC((NVL(TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta)), SYSDATE) - a.hr_atendimento) * 1440, 0) AS min_duracao_ps,
    TRUNC((NVL(TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta)), SYSDATE) - a.hr_atendimento) * 24, 2) AS hora_duracao_ps,
    -- Interna??o e Fluxo
    i.cd_atendimento AS cd_atendimento_int,
    i.hr_atendimento AS hr_inicio_internacao,
    mov_fisica.dh_chegada_leito AS hr_chegada_leito_fisico,
    doc.tp_documento AS tp_doc_aih,
    doc.dh_criacao AS dh_geracao_aih,
    -- M?tricas de Flow (Decis?o e Porta)
    CASE WHEN doc.dh_criacao IS NOT NULL THEN
        ROUND((doc.dh_criacao - a.hr_atendimento) * 1440, 0)
    ELSE NULL END AS min_entrada_ate_decisao,
    ROUND((mov_fisica.dh_chegada_leito - doc.dh_criacao) * 1440, 0) AS min_decisao_internado,
    CASE
        WHEN mov_fisica.dh_chegada_leito IS NOT NULL AND doc.dh_criacao IS NOT NULL THEN
            ROUND((mov_fisica.dh_chegada_leito - doc.dh_criacao) * 1440, 0)
        WHEN i.cd_atendimento IS NOT NULL AND mov_fisica.dh_chegada_leito IS NULL AND doc.dh_criacao IS NOT NULL THEN
             ROUND((SYSDATE - doc.dh_criacao) * 1440, 0)
        WHEN i.cd_atendimento IS NULL AND doc.dh_criacao IS NOT NULL THEN
            ROUND((SYSDATE - doc.dh_criacao) * 1440, 0)
        ELSE NULL
    END AS min_decisao_ate_int,
    ROUND((mov_fisica.dh_chegada_leito - a.hr_atendimento) * 1440, 0) AS min_porta_internacao,
    CASE
        WHEN i.tp_atendimento = 'I' AND i.dt_alta IS NOT NULL THEN
            ROUND(i.dt_alta - i.hr_atendimento, 4) -- Resultado em dias decimais
        ELSE NULL
    END AS dias_duracao_internacao_ps,
    i.hr_alta AS hr_alta_int,
    ROUND(i.hr_alta - i.hr_atendimento, 4) AS tmp_int
FROM atendime a
JOIN paciente p ON a.cd_paciente = p.cd_paciente
LEFT JOIN atendime i ON a.cd_paciente = i.cd_paciente
    AND i.tp_atendimento = 'I'
    AND i.cd_convenio = 1
    AND i.hr_atendimento >= a.hr_atendimento
    AND (i.hr_atendimento - NVL(TRUNC(a.dt_alta) + (a.hr_alta - TRUNC(a.hr_alta)), SYSDATE)) < 1
LEFT JOIN (
    SELECT
        m.cd_atendimento,
        MIN(m.hr_mov_int) AS dh_chegada_leito
    FROM mov_int m
    JOIN leito l ON m.cd_leito = l.cd_leito
    WHERE l.cd_unid_int IN (8, 7, 19, 2)
    GROUP BY m.cd_atendimento
) mov_fisica ON mov_fisica.cd_atendimento = i.cd_atendimento
LEFT JOIN (
    SELECT cd_atendimento, tp_documento, dh_criacao FROM (
        SELECT pdc.cd_atendimento,
               CASE
                   WHEN pdc.cd_objeto = 465 THEN 'AIH'
                   WHEN pdc.cd_objeto = 495 THEN 'Solicita??o de Interna??o'
                   ELSE 'Outros'
               END AS tp_documento,
               pdc.dh_criacao,
               ROW_NUMBER() OVER (PARTITION BY pdc.cd_atendimento ORDER BY pdc.dh_criacao ASC) as rn
        FROM pw_documento_clinico pdc
        WHERE pdc.cd_objeto IN (465, 495)
    ) WHERE rn = 1
) doc ON a.cd_atendimento = doc.cd_atendimento
LEFT JOIN triagem_atendimento ta ON ta.cd_atendimento = a.cd_atendimento
LEFT JOIN sacr_cor_referencia sr ON sr.cd_cor_referencia = ta.cd_cor_referencia
LEFT JOIN (
    SELECT * FROM (
        SELECT
            ra.cd_atendimento,
            pdc.dh_criacao,
            pdc.dh_fechamento,
            pdc.cd_documento_clinico,
            pres.nm_prestador,
            ROW_NUMBER() OVER(PARTITION BY ra.cd_atendimento ORDER BY ra.tz_registro_auditoria ASC) as rn_medico
        FROM registro_auditoria ra
        INNER JOIN pw_documento_clinico pdc
           ON ra.cd_documento_clinico = pdc.cd_documento_clinico
           AND TO_CHAR(ra.tz_registro_auditoria, 'DD/MM/YYYY HH24:MI:SS') = TO_CHAR(pdc.dh_criacao, 'DD/MM/YYYY HH24:MI:SS')
        INNER JOIN prestador pres ON pdc.cd_prestador = pres.cd_prestador
        WHERE ra.tp_registro_auditoria = 'INC'
          AND pres.cd_tip_presta = 8
    ) WHERE rn_medico = 1
) cons_med ON cons_med.cd_atendimento = a.cd_atendimento
-- Subquery corrigida para evitar a duplica??o por ITPRE_MED
LEFT JOIN (
    SELECT * FROM (
        SELECT
            pm.cd_atendimento,
            pm.dh_impressao,
            tp.ds_tip_presc,
            ROW_NUMBER() OVER (PARTITION BY pm.cd_atendimento ORDER BY pm.dh_impressao DESC) as rn_alta
        FROM pre_med pm
        JOIN itpre_med ipm ON pm.cd_pre_med = ipm.cd_pre_med
        JOIN tip_presc tp ON tp.cd_tip_presc = ipm.cd_tip_presc
        WHERE ipm.cd_tip_presc IN ('8681', '8682', '8683')
    ) WHERE rn_alta = 1
) alta_med ON a.cd_atendimento = alta_med.cd_atendimento
WHERE a.cd_convenio = 2
  AND a.cd_ori_ate IN (5, 11)
  AND a.tp_atendimento = 'U'
/

GRANT SELECT ON vw_ttmppctv1 TO bimaice;
