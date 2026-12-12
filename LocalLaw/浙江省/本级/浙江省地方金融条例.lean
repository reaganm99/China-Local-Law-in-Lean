import Std

/- 《浙江省地方金融条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
-/

namespace LocalLaw.«浙江省».«本级».«浙江省地方金融条例»

/- 原文
第二十七条　非金融企业存在资金周转困难或者资不抵债情况，可能引发或者已经形成重大金融风险的，由非金融企业所在地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作。
设区的市、县（市、区）人民政府可以采取措施支持前款规定的企业开展资产重组，协调债权人达成债务处置共识，指导债权人成立债权人委员会。
-/

/- 非金融企业重大金融风险的属地处置。非金融企业有资金周转困难或资不抵债，并可能引发或已形成重大金融风险时，由企业所在地设区的市、县（市、区）人民政府组织协调处置。 -/
def localRiskCoordinationRequired
    (nonFinancial cashFlowDifficulty insolvent potentialMajorRisk actualMajorRisk : Bool) : Bool :=
  nonFinancial && (cashFlowDifficulty || insolvent) && (potentialMajorRisk || actualMajorRisk)

theorem insolvencyAndActualRiskTriggerCoordination (cashFlowDifficulty potentialMajorRisk : Bool) :
    localRiskCoordinationRequired true cashFlowDifficulty true potentialMajorRisk true = true := by
  cases cashFlowDifficulty <;> cases potentialMajorRisk <;> rfl

example : localRiskCoordinationRequired true true false true false = true := rfl
example : localRiskCoordinationRequired true false true false false = false := rfl
example : localRiskCoordinationRequired true false false true true = false := rfl

/- 原文
第四十九条　依照本条例规定对地方金融组织实施处罚的，实施处罚的部门可以对负有责任的法定代表人、董事（理事）、监事、高级管理人员、经营管理人员和其他直接责任人员给予警告；依照本条例规定给予地方金融组织罚款处罚的，可以对责任人员处地方金融组织罚款数额百分之五以上百分之十以下罚款。
-/

/- 地方金融组织被罚款时对责任人员的罚款裁量。组织依本条例被罚款时，可以对负有责任的人员按组织罚款数额的百分之五至百分之十处以罚款，两端均含。 -/
def personalFineAllowed (organizationFine personalFine : Nat)
    (organizationFinedUnderRegulation personallyResponsible : Bool) : Prop :=
  organizationFinedUnderRegulation = true ∧ personallyResponsible = true ∧
    5 * organizationFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * organizationFine

theorem fineBelowLowerBoundExcluded {organizationFine personalFine : Nat}
    (below : 100 * personalFine < 5 * organizationFine) :
    ¬ personalFineAllowed organizationFine personalFine true true := by
  intro authorization
  exact (Nat.not_lt_of_ge authorization.2.2.1) below

example : personalFineAllowed 10000 500 true true := by
  unfold personalFineAllowed
  decide

example : personalFineAllowed 10000 1000 true true := by
  unfold personalFineAllowed
  decide

example : ¬ personalFineAllowed 10000 499 true true := by
  unfold personalFineAllowed
  decide

example : ¬ personalFineAllowed 10000 500 true false := by
  unfold personalFineAllowed
  decide

end LocalLaw.«浙江省».«本级».«浙江省地方金融条例»
