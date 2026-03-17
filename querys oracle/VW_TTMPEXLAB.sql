PROMPT CREATE OR REPLACE VIEW vw_ttmpexlab
CREATE OR REPLACE VIEW vw_ttmpexlab (
  cd_meio_transporte,
  hr_atendimento,
  cd_atendimento,
  nm_paciente,
  cd_ped_lab,
  cd_itped_lab,
  cd_pre_med,
  nm_exa_lab,
  hr_ped_lab,
  dt_coleta,
  hr_laudo,
  dt_assinado,
  dt_entrega,
  minuto_realizado,
  minuto,
  hora
) AS
SELECT
    a.cd_meio_transporte,
    a.hr_atendimento,
    a.cd_atendimento,
    p.nm_paciente,
    il.cd_ped_lab,
    il.cd_itped_lab,
    pl.cd_pre_med,
    el.nm_exa_lab,
    pl.hr_ped_lab,  --hora pedido
    am.dt_coleta,   --hora coleta
    il.hr_laudo,    --hora do laudo
    il.dt_assinado, --hora libera??o pro m?dico
    il.dt_entrega,   --hora previs?o
    Round((il.dt_assinado - am.dt_coleta) * 1440) AS minuto_realizado,
    Round((il.dt_assinado - pl.hr_ped_lab) * 1440) AS minuto,
    Round((il.dt_assinado - pl.hr_ped_lab) * 24 , 2) AS hora
FROM ped_lab pl
JOIN itped_lab il ON pl.cd_ped_lab = il.cd_ped_lab
JOIN dbamv.atendime a ON a.cd_atendimento = pl.cd_atendimento
JOIN dbamv.paciente p ON a.cd_paciente = p.cd_paciente
JOIN dbamv.exa_lab el ON el.cd_exa_lab =  il.cd_exa_lab
JOIN (
    SELECT
        aml.cd_itped_lab,
        MIN(amt.dt_coleta) AS dt_coleta
    FROM dbamv.amostra_exa_lab aml
    JOIN dbamv.amostra amt ON amt.cd_amostra = aml.cd_amostra
    WHERE amt.dt_coleta IS NOT NULL
    GROUP BY aml.cd_itped_lab
) am ON am.cd_itped_lab = il.cd_itped_lab
WHERE
  IL.CD_LABORATORIO <> 3          -- desconsiderar laboratorios externo: FRACIONAMENTO APOIO
  AND a.tp_atendimento = 'U'
  AND a.cd_convenio = 2 -- SUS + conv?nio
  AND a.cd_ori_ate IN ('5','11')  -- portas de origem
  AND am.dt_coleta IS NOT NULL
/

GRANT SELECT ON vw_ttmpexlab TO bimaice;
