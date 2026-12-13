import Std

/- 《营口市促进民营经济发展条例》
营口市人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2025-12-23
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市促进民营经济发展条例»

/- 原文
第十条　各级人民政府及其有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待民营经济组织，不得因所有制形式不同设置不平等标准或者条件。
-/

/- 政策措施中的所有制平等待遇。政府及有关部门在法定权限内制定、实施条文所列政策措施时，不得因所有制形式不同设置不平等标准或条件。 -/
def unequalPolicyBan (covered formulates implements ownershipDistinction : Bool) : Bool :=
  covered && (formulates || implements) && ownershipDistinction

theorem ownershipBanCoversBothPolicyStages (formulates implements : Bool)
    (h : formulates = true ∨ implements = true) :
    unequalPolicyBan true formulates implements true = true := by
  simpa [unequalPolicyBan] using h

example : unequalPolicyBan true false true true = true := by decide
example : unequalPolicyBan true true false false = false := by decide

/- 原文
第三十一条　申请不动产登记的民营经济组织不符合登记条件，但相关材料可以补正的，有关部门应当按照各自职责指导、协助民营经济组织补正相关材料。
不动产登记机构根据不动产权属来源证明材料、不动产权属证书、登记原因证明文件等材料为民营经济组织依法办理不动产登记。
-/

/- 民营经济组织不动产登记材料补正。民营经济组织申请不动产登记，未符合登记条件但材料可以补正时，有关部门按各自职责指导、协助。 -/
def correctionHelpRequired (privateApplicant applied eligible correctable : Bool) : Bool :=
  privateApplicant && applied && !eligible && correctable

theorem correctablePrivateApplicationRequiresHelp (privateApplicant applied correctable : Bool)
    (h : privateApplicant = true ∧ applied = true ∧ correctable = true) :
    correctionHelpRequired privateApplicant applied false correctable = true := by
  rcases h with ⟨hp, ha, hc⟩
  simp [correctionHelpRequired, hp, ha, hc]

example : correctionHelpRequired true true false true = true := by decide
example : correctionHelpRequired true true false false = false := by decide
example : correctionHelpRequired true true true true = false := by decide

end LocalLaw.«辽宁省».«营口市».«营口市促进民营经济发展条例»
