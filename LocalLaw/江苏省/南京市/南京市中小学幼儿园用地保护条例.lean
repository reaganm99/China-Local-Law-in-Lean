import Std

/- 《南京市中小学幼儿园用地保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
-/

namespace LocalLaw.«江苏省».«南京市».«南京市中小学幼儿园用地保护条例»

/- 原文
第十条　中小学、幼儿园规划用地不得擅自变更。因公共利益确需变更的，市规划行政主管部门应当征求市教育行政主管部门的意见，报市人民政府批准。
-/

/- 规划用地变更。因公共利益确需变更时，市规划行政主管部门应征求市教育行政主管部门意见并报市人民政府批准。 -/
def landChangeConditionsMet (publicInterestNecessity educationConsulted cityApproved : Bool) : Bool :=
  publicInterestNecessity && educationConsulted && cityApproved

theorem missingEducationConsultationFails (approved : Bool) :
    landChangeConditionsMet true false approved = false := by
  cases approved <;> decide

example : landChangeConditionsMet true true true = true := by decide
example : landChangeConditionsMet true true false = false := by decide

/- 原文
第十四条　配套建设的中小学、幼儿园应当和开发建设首期项目同步规划、同步建设、同步交付使用。
-/

/- 开发建设首期配套学校和幼儿园。配套学校和幼儿园需与开发建设首期项目同步规划、建设和交付使用。 -/
def synchronizedWithFirstPhase (planning construction delivery : Bool) : Bool :=
  planning && construction && delivery

theorem lateDeliveryFailsSynchronization (planning construction : Bool) :
    synchronizedWithFirstPhase planning construction false = false := by
  cases planning <;> cases construction <;> decide

example : synchronizedWithFirstPhase true true true = true := by decide
example : synchronizedWithFirstPhase false true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市中小学幼儿园用地保护条例»
