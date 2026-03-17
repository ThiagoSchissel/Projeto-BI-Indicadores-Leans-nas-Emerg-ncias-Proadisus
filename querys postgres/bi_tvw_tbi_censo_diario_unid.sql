-- View: public.bi_tvw_tbi_censo_diario_unid

-- DROP VIEW public.bi_tvw_tbi_censo_diario_unid;

CREATE OR REPLACE VIEW public.bi_tvw_tbi_censo_diario_unid
 AS
 SELECT data_unid::timestamp without time zone AS data_unid,
    cd_unid_int,
    ds_unidade::character varying AS ds_unidade,
    cd_atendimento::integer AS cd_atendimento,
    qt_dias_permanencia_atual,
    qtd_pac_int_00h,
    qtd_entradas,
    qtd_saidas,
    qtd_ent_transf,
    qtd_saida_transf,
    qtd_altas,
    soma_dias_perm_saida,
    saldo_parcial,
    fl_internacao_original::integer AS fl_internacao_original
   FROM mv.vw_tbi_censo_diario_detalhe;

ALTER TABLE public.bi_tvw_tbi_censo_diario_unid
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tbi_censo_diario_unid TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tbi_censo_diario_unid TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tbi_censo_diario_unid TO postgres;

