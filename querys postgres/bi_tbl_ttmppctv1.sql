CREATE TABLE public.bi_tbl_ttmppctv1 AS
SELECT 
    status::character varying,
    cd_atendimento_urg::integer,
    cd_paciente,
    nm_paciente::character varying,
    cd_meio_transporte::integer,
    dh_entrada_urg::timestamp without time zone,
    chamada_triagem::timestamp without time zone,
    min_ate_triagem::numeric(10,2),
    hora_ate_triagem::numeric(10,2),
    hr_inicio_triagem::timestamp without time zone,
    hr_fim_triagem::timestamp without time zone,
    cor_triagem::character varying,
    min_duracao_triagem::numeric(10,2),
    hr_duracao_triagem::numeric(10,2),
    hr_inicio_cons_med_u::character varying,
    hr_fim_cons_med_u::character varying,
    cd_doc_cons_med::integer,
    nm_med_atend_urg::character varying,
    min_cons_med::numeric(10,2),
    hr_cons_med::numeric(10,2),
    min_cons_med_fim_triagem::numeric(10,2),
    min_cons_med_inicio_atend::numeric(10,2),
    min_alta_cons_med::numeric(10,2),
    dh_alta_urg::timestamp without time zone,
    min_duracao_ps::integer,
    hora_duracao_ps::numeric(10,2),
    cd_atendimento_int::integer,
    hr_inicio_internacao::timestamp without time zone,
    hr_chegada_leito_fisico::timestamp without time zone,
    tp_doc_aih::character varying,
    dh_geracao_aih::timestamp without time zone,
    min_entrada_ate_decisao::integer,
    min_decisao_internado::integer,
    min_decisao_ate_int::integer,
    min_porta_internacao::integer,
    alta_prescrita::character varying,
    hr_alta_prescrita::timestamp without time zone,
    min_duracao_ps_presc::integer,
    hora_duracao_ps_presc::integer,
    dh_emissao_senha::timestamp without time zone,
    min_senha_atend::integer,
    dias_duracao_internacao_ps::numeric(10,4),
    hr_alta_int,
    tmp_int::numeric(10,4)
FROM mv.vw_ttmppctv1
WHERE dh_entrada_urg >= '2025-10-01 00:00:00';

-- Índice de data para filtros de tempo
CREATE INDEX idx_bi_ttmppct_dh_entrada ON public.bi_tbl_ttmppctv1 (dh_entrada_urg);

-- Índice por atendimento para buscas pontuais
CREATE INDEX idx_bi_ttmppct_cd_atend ON public.bi_tbl_ttmppctv1 (cd_atendimento_urg);