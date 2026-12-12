import Std

/- 《无锡市测绘管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2023-12-12
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市测绘管理条例»

/- 原文
第十六条　从事测绘活动的单位应当依法取得测绘资质。市测绘主管部门受省测绘主管部门委托，审批相应等级测绘资质。
-/

/- 市主管部门资质审批。将省主管部门委托与等级属于委托范围作为市主管部门审批的条件 -/
def cityMayApproveQualification (provincialDelegation coveredGrade : Bool) : Bool :=
  provincialDelegation && coveredGrade

theorem cityApprovalRequiresDelegationAndGrade (delegated covered : Bool) :
    cityMayApproveQualification delegated covered = true ↔
      delegated = true ∧ covered = true := by
  simp [cityMayApproveQualification]

example : cityMayApproveQualification true true = true := by decide
example : cityMayApproveQualification true false = false := by decide
example : cityMayApproveQualification false true = false := by decide

/- 原文
第四十一条　测绘单位违反本条例规定，情节严重的，测绘主管部门可以报请测绘资质审批机关依法降低其测绘资质等级或者吊销其测绘资质证书。
-/

/- 严重违法的报请权限。测绘单位违反本条例且情节严重时，测绘主管部门可以报请资质审批机关依法处理 -/
def qualificationReferralAllowed (violatedRegulation serious : Bool) : Bool :=
  violatedRegulation && serious

theorem seriousViolationEnablesReferral (violation serious : Bool) :
    qualificationReferralAllowed violation serious = true ↔
      violation = true ∧ serious = true := by
  simp [qualificationReferralAllowed]

example : qualificationReferralAllowed true true = true := by decide
example : qualificationReferralAllowed true false = false := by decide
example : qualificationReferralAllowed false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市测绘管理条例»
