-- View: public.bi_tvw_ttmpeximg

-- DROP VIEW public.bi_tvw_ttmpeximg;

CREATE OR REPLACE VIEW public.bi_tvw_ttmpeximg
 AS
 SELECT hr_atendimento::timestamp without time zone AS hr_atendimento,
    cd_atendimento::integer AS cd_atendimento,
    nm_paciente::character varying AS nm_paciente,
    cd_ped_rx,
    cd_itped_rx,
    accessionnumber::integer AS accessionnumber,
    cd_set_exa::integer AS cd_set_exa,
    nm_set_exa::character varying AS nm_set_exa,
    reqprocdescription::character varying AS reqprocdescription,
    cd_laudo::integer AS cd_laudo,
    hora_integra::timestamp without time zone AS hora_integra,
    hr_realizado::timestamp without time zone AS hr_realizado,
    dh_laudo::timestamp without time zone AS dh_laudo,
    dh_pedido::timestamp without time zone AS dh_pedido,
    minuto_realizacao::integer AS minuto_realizacao,
    minuto_laudo::integer AS minuto_laudo,
    minuto::integer AS minuto,
    hora::integer AS hora
   FROM mv.vw_ttmpeximg
  WHERE dh_pedido >= '2025-11-01 00:00:00'::timestamp without time zone;

ALTER TABLE public.bi_tvw_ttmpeximg
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_ttmpeximg TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_ttmpeximg TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_ttmpeximg TO postgres;

