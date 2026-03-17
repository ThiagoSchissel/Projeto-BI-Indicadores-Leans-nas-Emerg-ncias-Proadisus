-- View: public.bi_tvw_ttmpexlab

-- DROP VIEW public.bi_tvw_ttmpexlab;

CREATE OR REPLACE VIEW public.bi_tvw_ttmpexlab
 AS
 SELECT hr_atendimento::timestamp without time zone AS hr_atendimento,
    cd_atendimento::integer AS cd_atendimento,
    nm_paciente::character varying AS nm_paciente,
    cd_meio_transporte::integer AS cd_meio_transporte,
    cd_ped_lab::integer AS cd_ped_lab,
    cd_itped_lab,
    cd_pre_med,
    nm_exa_lab::character varying AS nm_exa_lab,
    hr_ped_lab::timestamp without time zone AS hr_ped_lab,
    dt_coleta::timestamp without time zone AS dt_coleta,
    hr_laudo::timestamp without time zone AS hr_laudo,
    dt_assinado::timestamp without time zone AS dt_assinado,
    dt_entrega::timestamp without time zone AS dt_entrega,
    minuto_realizado::integer AS minuto_realizado,
    minuto::integer AS minuto,
    hora::numeric(10,2) AS hora
   FROM mv.vw_ttmpexlab
  WHERE hr_ped_lab >= '2025-11-01 00:00:00'::timestamp without time zone;
