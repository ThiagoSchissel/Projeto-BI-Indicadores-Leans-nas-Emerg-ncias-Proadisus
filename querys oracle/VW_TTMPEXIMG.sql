PROMPT CREATE OR REPLACE VIEW vw_ttmpeximg
CREATE OR REPLACE VIEW vw_ttmpeximg (
  hr_atendimento,
  cd_atendimento,
  nm_paciente,
  cd_ped_rx,
  cd_itped_rx,
  accessionnumber,
  cd_set_exa,
  nm_set_exa,
  reqprocdescription,
  cd_laudo,
  hora_integra,
  hr_realizado,
  dh_laudo,
  dh_pedido,
  minuto_realizacao,
  minuto_laudo,
  minuto,
  hora
) AS
SELECT
    a.hr_atendimento,
    a.cd_atendimento,
    p.nm_paciente,
    it.cd_ped_rx,
    it.cd_itped_rx,
    MAX(imgp.accessionnumber) as accessionnumber,
    se.cd_set_exa,
    se.nm_set_exa,
    MAX(wl.reqprocdescription) as reqprocdescription,
    lr.cd_laudo,
    it.dt_integra AS hora_integra,
    MIN(imgp.studytime) AS hr_realizado,
    (MAX(lr.dt_laudo) + (MAX(lr.hr_laudo) - TRUNC(MAX(lr.hr_laudo)))) AS dh_laudo,
    (MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido)))) AS dh_pedido,
    ROUND((MAX(imgp.studytime) -(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 1440, 2) AS minuto_realizacao,
    ROUND(((MAX(lr.dt_laudo) + (MAX(lr.hr_laudo) - TRUNC(MAX(lr.hr_laudo))))-(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 1440, 0) AS minuto_laudo,
    -- C?lculos
    CASE
    WHEN se.cd_set_exa = 2 THEN
      ROUND((MAX(imgp.studytime) -(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 1440, 2)
    ELSE
      ROUND(((MAX(lr.dt_laudo) + (MAX(lr.hr_laudo) - TRUNC(MAX(lr.hr_laudo))))-(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 1440, 0)
    END AS minuto,
    CASE
    WHEN se.cd_set_exa = 2 THEN
      ROUND((MAX(imgp.studytime) -(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 24, 2)
    ELSE
      ROUND(((MAX(lr.dt_laudo) + (MAX(lr.hr_laudo) - TRUNC(MAX(lr.hr_laudo))))-(MIN(pr.dt_pedido) + (MIN(pr.hr_pedido) - TRUNC(MIN(pr.hr_pedido))))) * 24, 0)
    END AS hora
FROM dbamv.ped_rx pr
JOIN dbamv.itped_rx it  ON it.cd_ped_rx = pr.cd_ped_rx
JOIN dbamv.atendime a   ON a.cd_atendimento = pr.cd_atendimento
JOIN dbamv.paciente p   ON a.cd_paciente = p.cd_paciente
JOIN dbamv.set_exa se   ON pr.cd_set_exa = se.cd_set_exa
LEFT JOIN dbamv.laudo_rx lr ON lr.cd_ped_rx = pr.cd_ped_rx
-- Dica: Se houver duplicidade por causa do PACS, considere filtrar apenas 1 registro no JOIN ou usar a l?gica abaixo
JOIN mpacs.mwl_data wl ON wl.accessionnumber = To_Char(it.cd_itped_rx)
JOIN mpacs.imageviewfullpath imgp ON imgp.accessionnumber = wl.accessionnumber
WHERE a.tp_atendimento = 'U'
  AND a.cd_convenio = 2
  AND pr.cd_set_exa in ('2','3','4')
  AND a.cd_ori_ate IN ('5','11')
  AND it.dt_integra IS NOT NULL
  AND it.sn_realizado = 'S'
  AND a.hr_atendimento >= SYSDATE - 90
 -- AND a.cd_atendimento = 267699
 -- AND it.cd_itped_rx = 198865
GROUP BY
    -- Mantive apenas os dados "Fixos" do pedido e do paciente
    a.hr_atendimento,
    a.cd_atendimento,
    p.nm_paciente,
    it.cd_ped_rx,
    it.cd_itped_rx,
    se.cd_set_exa,
    se.nm_set_exa,
    it.dt_integra,
    lr.cd_laudo
/

GRANT SELECT ON vw_ttmpeximg TO bimaice;
