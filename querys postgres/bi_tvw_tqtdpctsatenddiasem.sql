-- View: public.bi_tvw_tqtdpctsatenddiasem

-- DROP VIEW public.bi_tvw_tqtdpctsatenddiasem;

CREATE OR REPLACE VIEW public.bi_tvw_tqtdpctsatenddiasem
 AS
 SELECT data_referencia::date AS dt_referencia,
    dia_semana_numero,
    dia_semana_nome,
    total_pacientes::integer AS qtd_pacientes
   FROM mv.vw_tqtdpctsatenddiasem;

ALTER TABLE public.bi_tvw_tqtdpctsatenddiasem
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tqtdpctsatenddiasem TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tqtdpctsatenddiasem TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tqtdpctsatenddiasem TO postgres;

