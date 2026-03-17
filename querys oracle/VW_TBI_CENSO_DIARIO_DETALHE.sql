PROMPT CREATE OR REPLACE VIEW vw_tbi_censo_diario_detalhe
CREATE OR REPLACE VIEW vw_tbi_censo_diario_detalhe (
  data_unid,
  cd_unid_int,
  ds_unidade,
  cd_atendimento,
  qtd_pac_int_00h,
  qtd_entradas,
  qtd_ent_transf,
  qtd_saidas,
  qtd_saida_transf,
  qtd_altas,
  qt_dias_permanencia_atual,
  soma_dias_perm_saida,
  saldo_parcial,
  fl_internacao_original
) AS
SELECT
    v."DATA_UNID",v."CD_UNID_INT",v."DS_UNIDADE",v."CD_ATENDIMENTO",v."QTD_PAC_INT_00H",v."QTD_ENTRADAS",v."QTD_ENT_TRANSF",v."QTD_SAIDAS",v."QTD_SAIDA_TRANSF",v."QTD_ALTAS",v."QT_DIAS_PERMANENCIA_ATUAL",v."SOMA_DIAS_PERM_SAIDA",v."SALDO_PARCIAL",
    CASE
        WHEN v.qtd_entradas = 1
         AND v.qtd_ent_transf = 0 -- Garante que N?O ? transfer?ncia entre alas
         AND a.cd_atendimento_pai IS NULL -- Garante que ? o atendimento principal
        THEN 1 ELSE 0
    END AS fl_internacao_original
FROM mview_bi_censo_diario v
JOIN dbamv.atendime a ON v.cd_atendimento = a.cd_atendimento
/

GRANT SELECT ON vw_tbi_censo_diario_detalhe TO bimaice;
