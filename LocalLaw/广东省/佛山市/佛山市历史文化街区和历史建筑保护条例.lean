import Std

/- 《佛山市历史文化街区和历史建筑保护条例》
佛山市人民代表大会常务委员会 · 索引公布日 2020-05-12，施行日 2020-05-12
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
-/

namespace LocalLaw.«广东省».«佛山市».«佛山市历史文化街区和历史建筑保护条例»

/- 原文
第七条　市、区人民政府设立的历史文化保护专家委员会，由规划、建筑、文化、历史、土地、社会、法律和经济等领域的专业人士组成，负责历史文化街区和历史建筑保护管理中相关内容的审议，为市、区人民政府决策提供咨询意见。
-/

/- 专家委员会职责。保护管理相关内容审议和决策咨询均属于专家委员会职责。 -/
inductive CommitteeTask where
  | protectionReview
  | governmentAdvice
  | buildingRepair
def committeeTask : CommitteeTask → Bool
  | .protectionReview | .governmentAdvice => true
  | .buildingRepair => false
theorem reviewAndAdvice :
    committeeTask .protectionReview && committeeTask .governmentAdvice = true := by rfl
example : committeeTask .governmentAdvice = true := by rfl
example : committeeTask .buildingRepair = false := by rfl

/- 原文
第三十七条　历史建筑由所有权人负责维护和修缮。所有权人、使用权人、管理人另有约定的，从其约定。所有权不明或者由政府代管的，由市、区人民政府负责维护和修缮。
经所有权人同意并签署历史建筑委托维护修缮协议的，区建设主管部门代为维护修缮，所需费用由所有权人承担。
-/

/- 区建设主管部门委托代修。所有权人同意且签署协议时，区建设主管部门代为维护修缮，费用由所有权人承担。 -/
inductive DelegatedRepair where
  | districtDepartmentOwnerPays
  | conditionsUnmet
def delegatedRepair (ownerConsents agreementSigned : Bool) : DelegatedRepair :=
  if ownerConsents && agreementSigned then .districtDepartmentOwnerPays else .conditionsUnmet
theorem unsignedNotDelegated (consent : Bool) :
    delegatedRepair consent false = .conditionsUnmet := by cases consent <;> rfl
example : delegatedRepair true true = .districtDepartmentOwnerPays := by rfl
example : delegatedRepair false true = .conditionsUnmet := by rfl

end LocalLaw.«广东省».«佛山市».«佛山市历史文化街区和历史建筑保护条例»
