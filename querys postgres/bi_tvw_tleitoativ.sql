-- View: public.bi_tvw_tleitoativ

-- DROP VIEW public.bi_tvw_tleitoativ;

CREATE OR REPLACE VIEW public.bi_tvw_tleitoativ
 AS
 SELECT l.cd_leito,
    l.ds_leito,
    l.ds_enfermaria,
    unid.ds_unid_int AS unidade_internacao
   FROM mv.leito l
     JOIN mv.unid_int unid ON unid.cd_unid_int = l.cd_unid_int
  WHERE l.sn_extra::text <> 'S'::text AND l.dt_desativacao IS NULL;

ALTER TABLE public.bi_tvw_tleitoativ
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tleitoativ TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tleitoativ TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tleitoativ TO postgres;

