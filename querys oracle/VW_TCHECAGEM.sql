PROMPT CREATE TABLE vw_tchecagem
CREATE TABLE vw_tchecagem (
  cd_convenio               NUMBER(4,0)   NULL,
  tp_atendimento            VARCHAR2(1)   NULL,
  cd_ori_ate                NUMBER(12,0)  NULL,
  cd_atendimento            NUMBER(10,0)  NOT NULL,
  nm_paciente               VARCHAR2(200) NULL,
  ds_unid_int               VARCHAR2(30)  NULL,
  nm_setor                  VARCHAR2(70)  NULL,
  ds_ori_ate                VARCHAR2(30)  NULL,
  cd_prescricao             NUMBER(8,0)   NOT NULL,
  hr_prescrito              DATE          NOT NULL,
  cd_itpre_med              NUMBER(10,0)  NOT NULL,
  ds_medicamento            VARCHAR2(60)  NOT NULL,
  nm_curto_prescriptor      VARCHAR2(40)  NOT NULL,
  cd_solsai_pro             NUMBER        NULL,
  hr_solsai_pro             DATE          NULL,
  emis_etiq                 DATE          NULL,
  min_presc_farm            NUMBER        NULL,
  farm_etiq                 VARCHAR2(40)  NULL,
  hr_checagem               DATE          NULL,
  prestador_checagem        VARCHAR2(30)  NULL,
  min_farm_chec             NUMBER        NULL,
  qt_consumo                NUMBER        NULL,
  sn_suspenso               VARCHAR2(1)   NULL,
  cd_justificativa_checagem NUMBER        NULL,
  ds_justificativa_checagem VARCHAR2(200) NULL,
  min_presc_chec            NUMBER        NULL,
  min_presc_chec_s          NUMBER        NULL,
  rn                        NUMBER        NULL
)
  STORAGE (
    NEXT       1024 K
  )
/


GRANT SELECT ON vw_tchecagem TO bimaice;
