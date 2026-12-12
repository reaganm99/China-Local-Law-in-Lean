import Std

/- 《天津市生态文明教育促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
-/

namespace LocalLaw.«天津市».«天津市生态文明教育促进条例»

/- 原文
第十一条　企业事业单位和其他生产经营者应当将生态文明教育纳入年度工作计划或者工作安排，结合自身特点，安排对从业人员的生态文明相关法律法规、政策标准等教育。
实行排污许可重点管理的企业事业单位和其他生产经营者的负责人、管理人员、环境保护设施操作人员，每年接受生态环境教育培训的时间不得少于八学时。
违反生态文明相关法律法规受到行政处罚的单位，其负责人及相关责任人员应当接受执法部门相应的法律法规等教育。
-/

/- 第十一条第二款年度生态环境教育培训最低学时。实行排污许可重点管理的单位和其他生产经营者，其负责人、管理人员和环境保护设施操作人员每年需至少接受八学时培训。模型只检查本款的最低学时要求。 -/
inductive TrainingRole where
  | personInCharge
  | manager
  | environmentalFacilityOperator
  | other

def coveredTrainingRole : TrainingRole → Bool
  | .personInCharge | .manager | .environmentalFacilityOperator => true
  | .other => false

def satisfiesAnnualMinimum
    (subjectToKeyPermitManagement : Bool) (role : TrainingRole) (hours : Nat) : Bool :=
  !(subjectToKeyPermitManagement && coveredTrainingRole role) || decide (8 ≤ hours)

theorem coveredOperatorMeetsMinimumIff (hours : Nat) :
    satisfiesAnnualMinimum true .environmentalFacilityOperator hours = true ↔
      8 ≤ hours := by
  simp [satisfiesAnnualMinimum, coveredTrainingRole]

example : satisfiesAnnualMinimum true .manager 8 = true := by decide
example : satisfiesAnnualMinimum true .personInCharge 7 = false := by decide
example : satisfiesAnnualMinimum false .manager 0 = true := by decide
example : satisfiesAnnualMinimum true .other 0 = true := by decide

end LocalLaw.«天津市».«天津市生态文明教育促进条例»
