import Std

/-
《北京市实施《中华人民共和国档案法》办法》 · 1997年10月16日通过，2001年8月3日第一次修正，2016年11月25日第二次修正
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
-/

namespace LocalLaw.«北京市».«档案法实施办法»

/- 原文
第九条　综合档案馆的设立、变更和撤销，由同级人民政府批准；专门档案馆的设立、变更和撤销，经市档案行政管理部门审核后，由市人民政府批准；单位档案机构的设立、变更和撤销，应当分别向市或者区档案行政管理部门申报登记。
-/

inductive ArchiveKind where
  | comprehensive | specialized | unit

-- 限于设立、变更或撤销。申报登记的管辖机关由调用方核实。
@[reducible]
def organizationProcedureMet (kind : ArchiveKind)
    (sameLevelApproval priorMunicipalReview municipalApproval filedWithCompetentOffice : Bool) :
    Prop :=
  match kind with
  | .comprehensive => sameLevelApproval = true
  | .specialized => priorMunicipalReview = true ∧ municipalApproval = true
  | .unit => filedWithCompetentOffice = true

theorem specializedArchiveRequiresPriorReview (localApproval review cityApproval filed : Bool) :
    organizationProcedureMet .specialized localApproval review cityApproval filed ↔
      review = true ∧ cityApproval = true := by
  rfl

example : organizationProcedureMet .specialized false true true false := by decide
example : ¬ organizationProcedureMet .specialized true false true true := by decide
example : organizationProcedureMet .unit false false false true := by decide

/- 原文
第三十二条　单位或者个人可以无偿利用其移交、捐赠、寄存在档案馆的档案；利用其他档案的，应当按照国家和本市的有关规定缴纳费用。
-/

-- 限于单位或个人利用档案馆档案。三个参数均指该利用者本人的行为。
@[reducible]
def eligibleForFreeUse (transferred donated deposited : Bool) : Prop :=
  transferred = true ∨ donated = true ∨ deposited = true

theorem ownContributionsQualifyForFreeUse (transferred donated deposited : Bool) :
    eligibleForFreeUse transferred donated deposited ↔
      transferred = true ∨ donated = true ∨ deposited = true := by
  rfl

example : eligibleForFreeUse false true false := by decide
example : eligibleForFreeUse false false true := by decide
example : ¬ eligibleForFreeUse false false false := by decide

end LocalLaw.«北京市».«档案法实施办法»


/- 《北京市实施《中华人民共和国档案法》办法》
北京市人民代表大会常务委员会 · 国家库快照版本 2c90e5b96214c50101648848ad866b96
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国档案法》办法».Extra3

/- 原文
第三条　本办法所称档案，是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会有保存价值的各种文字、图表、声像等不同形式的历史记录。
-/

/- 法定档案的形成、形式及保存价值。国家机构社会组织或个人活动直接形成的各种历史记录，具有国家社会保存价值，属于档案 -/
def archivalHistoricalRecordDefinition (stateBodyOrganizationOrIndividual directlyProducedInActivity historicalRecord publicPreservationValue : Bool) : Bool :=
  stateBodyOrganizationOrIndividual && directlyProducedInActivity && historicalRecord && publicPreservationValue

theorem archivalHistoricalRecordDefinitionBoundary :
    archivalHistoricalRecordDefinition true true true true = true ∧ archivalHistoricalRecordDefinition true true true false = false := by decide

example : archivalHistoricalRecordDefinition true true true true = true := by decide
example : archivalHistoricalRecordDefinition true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国档案法》办法».Extra3
