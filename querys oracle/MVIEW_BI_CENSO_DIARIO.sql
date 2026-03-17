PROMPT CREATE TABLE mview_bi_censo_diario
CREATE TABLE mview_bi_censo_diario (
  data_unid                 DATE         NULL,
  cd_unid_int               NUMBER(6,0)  NOT NULL,
  ds_unidade                VARCHAR2(30) NOT NULL,
  cd_atendimento            NUMBER(10,0) NULL,
  qtd_pac_int_00h           NUMBER       NULL,
  qtd_entradas              NUMBER       NULL,
  qtd_ent_transf            NUMBER       NULL,
  qtd_saidas                NUMBER       NULL,
  qtd_saida_transf          NUMBER       NULL,
  qtd_altas                 NUMBER       NULL,
  qt_dias_permanencia_atual NUMBER       NULL,
  soma_dias_perm_saida      NUMBER       NULL,
  saldo_parcial             NUMBER       NULL
)
  STORAGE (
    NEXT       1024 K
  )
/

PROMPT CREATE INDEX idx_mview_censo_data
CREATE INDEX idx_mview_censo_data
  ON mview_bi_censo_diario (
    data_unid
  )
  STORAGE (
    NEXT       1024 K
  )
/

PROMPT CREATE INDEX idx_mview_censo_unid
CREATE INDEX idx_mview_censo_unid
  ON mview_bi_censo_diario (
    cd_unid_int
  )
  STORAGE (
    NEXT       1024 K
  )
/


