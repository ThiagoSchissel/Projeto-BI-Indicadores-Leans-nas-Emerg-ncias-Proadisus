-- View: public.bi_tvw_tsetup_leito

-- DROP VIEW public.bi_tvw_tsetup_leito;

CREATE OR REPLACE VIEW public.bi_tvw_tsetup_leito
 AS
 SELECT cd_leito::integer AS cd_leito,
    unidade_internacao::character varying AS unidade_internacao,
    ds_enfermaria::character varying AS ds_enfermaria,
    ds_leito::character varying AS ds_leito,
    cd_atendimento_saiu::integer AS cd_atendimento_saiu,
    cd_atendimento_entrou::integer AS cd_atendimento_entrou,
    data_saida_anterior::timestamp without time zone AS data_saida_anterior,
    data_entrada_proximo::timestamp without time zone AS data_entrada_proximo,
    tempo_setup_minutos::integer AS tempo_setup_minutos,
    tempo_setup_horas::integer AS tempo_setup_horas,
    faixa_setup::character varying AS faixa_setup,
    data_competencia::timestamp without time zone AS data_competencia
   FROM mv.vw_tsetup_leito;

ALTER TABLE public.bi_tvw_tsetup_leito
    OWNER TO postgres;

GRANT SELECT ON TABLE public.bi_tvw_tsetup_leito TO backup_user;
GRANT SELECT ON TABLE public.bi_tvw_tsetup_leito TO pbi_select;
GRANT ALL ON TABLE public.bi_tvw_tsetup_leito TO postgres;

