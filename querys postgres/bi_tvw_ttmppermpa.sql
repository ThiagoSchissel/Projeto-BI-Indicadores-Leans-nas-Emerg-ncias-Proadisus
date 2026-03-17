-- View: public.bi_tvw_ttmppermpa

-- DROP VIEW public.bi_tvw_ttmppermpa;

CREATE OR REPLACE VIEW public.bi_tvw_ttmppermpa
 AS
 SELECT cd_atendimento::integer AS cd_atendimento,
    cd_paciente,
    nm_paciente::character varying AS nm_paciente,
    hr_atendimento::timestamp without time zone AS hr_atendimento,
    hr_alta::timestamp without time zone AS hr_alta,
    tempo_permanencia_formatado AS tempo_permanecia_formatado,
    minutos_permanencia::double precision AS minutos_permanecia,
    TRIM(BOTH FROM status_situacao)::character varying AS status_situacao
   FROM mv.vw_ttmppermpa;

ALTER TABLE public.bi_tvw_ttmppermpa
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_ttmppermpa TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_ttmppermpa TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_ttmppermpa TO postgres;

