-- View: public.bi_tvw_ttmpentrealtas

-- DROP VIEW public.bi_tvw_ttmpentrealtas;

CREATE OR REPLACE VIEW public.bi_tvw_ttmpentrealtas
 AS
 SELECT dt_atendimento::date AS dt_referencia,
    cd_atendimento::integer AS cd_atendimento,
    hr_alta_medica::timestamp without time zone AS hr_alta_medica,
    hr_alta::timestamp without time zone AS hr_alta,
    ds_unid_int::character varying AS ds_unid_int,
    tempo_em_minutos::integer AS tempo_em_minutos
   FROM mv.vw_ttmpentrealtas;

ALTER TABLE public.bi_tvw_ttmpentrealtas
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_ttmpentrealtas TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_ttmpentrealtas TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_ttmpentrealtas TO postgres;

