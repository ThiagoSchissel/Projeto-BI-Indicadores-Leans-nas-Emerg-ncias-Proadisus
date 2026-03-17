-- View: public.bi_tvw_tchecagem

-- DROP VIEW public.bi_tvw_tchecagem;

CREATE OR REPLACE VIEW public.bi_tvw_tchecagem
 AS
 SELECT cd_convenio::integer AS cd_convenio,
    tp_atendimento::character varying AS tp_atendimento,
    cd_ori_ate::integer AS cd_ori_ate,
    cd_atendimento::integer AS cd_atendimento,
    nm_paciente::character varying AS nm_paciente,
    ds_unid_int::character varying AS ds_unid_int,
    nm_setor::character varying AS nm_setor,
    ds_ori_ate::character varying AS ds_ori_ate,
    cd_prescricao,
    hr_prescrito::timestamp without time zone AS hr_prescrito,
    cd_itpre_med::integer AS cd_itpre_med,
    ds_medicamento::character varying AS ds_medicamento,
    nm_curto_prescriptor::character varying AS nm_curto_prescriptor,
    cd_solsai_pro::integer AS cd_solsai_pro,
    hr_solsai_pro::timestamp without time zone AS hr_solsai_pro,
    emis_etiq::timestamp without time zone AS emis_etiq,
    min_presc_farm::integer AS min_presc_farm,
    farm_etiq::character varying AS farm_etiq,
    hr_checagem::timestamp without time zone AS hr_checagem,
    prestador_checagem::character varying AS prestador_checagem,
    min_farm_chec::integer AS min_farm_chec,
    qt_consumo::integer AS qt_consumo,
    sn_suspenso::character varying AS sn_suspenso,
    cd_justificativa_checagem::integer AS cd_justificativa_checagem,
    ds_justificativa_checagem::character varying AS ds_justificativa_checagem,
    min_presc_chec::integer AS min_presc_chec,
    min_presc_chec_s::integer AS min_presc_chec_s
   FROM mv.vw_tchecagem;

ALTER TABLE public.bi_tvw_tchecagem
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tchecagem TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tchecagem TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tchecagem TO postgres;

