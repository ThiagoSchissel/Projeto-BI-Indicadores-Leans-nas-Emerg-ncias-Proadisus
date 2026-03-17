-- View: public.bi_tvw_tqtdpcthr

-- DROP VIEW public.bi_tvw_tqtdpcthr;

CREATE OR REPLACE VIEW public.bi_tvw_tqtdpcthr
 AS
 SELECT dt_referencia::timestamp without time zone AS dt_referencia,
    hora::character varying AS hora,
    qtd_pacientes_total::integer AS qtd_pacientes_total
   FROM mv.vw_tqtdpcthr;

ALTER TABLE public.bi_tvw_tqtdpcthr
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tqtdpcthr TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tqtdpcthr TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tqtdpcthr TO postgres;

