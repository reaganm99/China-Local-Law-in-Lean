import Std

/- 《白山市室外公共体育设施管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
-/

namespace LocalLaw.«吉林省».«白山市».«白山市室外公共体育设施管理条例»

/- 原文
第十四条　使用室外公共体育设施进行体育健身活动的，应当结合自身年龄和身体状况，合理选用适合自身的体育健身器材，注意安全防护，防止因使用不当造成自身伤害或者他人的人身财产损害。
-/

/- 器材选择。使用者应结合自身年龄和身体状况选择器材。 -/
def equipmentChoiceConsidersUser (ageConsidered physicalConditionConsidered : Bool) : Bool :=
  ageConsidered && physicalConditionConsidered
theorem equipmentChoiceConsidersUserCheck (physicalConditionConsidered : Bool) : equipmentChoiceConsidersUser false physicalConditionConsidered = false := by rfl
example : equipmentChoiceConsidersUser true true = true := by decide
example : equipmentChoiceConsidersUser false false = false := by decide

/- 原文
第二十条　本条例自2025年11月1日起实施。
-/

/- 施行日。按原文规定的日期起算。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool := decide (20251101 ≤ date)
theorem commencesOnSourceDate : inCommencementPeriod 20251101 = true := by decide
example : inCommencementPeriod 20251101 = true := by decide
example : inCommencementPeriod 20251031 = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市室外公共体育设施管理条例»
