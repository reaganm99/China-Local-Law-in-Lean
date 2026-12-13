import Std

/- 《南昌市见义勇为人员奖励和保护条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a7dd45b79
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市见义勇为人员奖励和保护条例»

/- 原文
第十四条　见义勇为基金应当用于：
（一）见义勇为人员的表彰、奖励、慰问；
（二）见义勇为牺牲、伤残人员的一次性补助；
（三）见义勇为人员的医疗费用补贴；
（四）办理见义勇为人员的人身保险；
（五）其他用于见义勇为人员的开支。 
-/

/- 基金用途。基金用于表彰奖励慰问、一次性补助、医疗费用补贴、人身保险及其他用于见义勇为人员的开支。 -/
inductive GoodSamaritanExpense where
  | commendationRewardComfort | deathOrDisabilityGrant | medicalSubsidy
  | personalInsurance | otherRecipientExpense | unrelated
  deriving DecidableEq
def permissibleGoodSamaritanExpense (expense : GoodSamaritanExpense) : Bool := expense != .unrelated
theorem goodSamaritanFundPurposes (expense : GoodSamaritanExpense) :
    permissibleGoodSamaritanExpense expense = true ↔ expense ≠ .unrelated := by
  cases expense <;> decide
example : permissibleGoodSamaritanExpense .personalInsurance = true := by decide
example : permissibleGoodSamaritanExpense .unrelated = false := by decide

/- 原文
第十九条　获得县级以上人民政府授予见义勇为荣誉称号的人员，在同等条件下，优先安排就业、入学、入伍、住房、工资晋级等。

-/

/- 同等条件优先。县级以上政府授予见义勇为称号人员，同等条件下享有所列安排的优先待遇。 -/
def priorityForRecognizedPerson (countyOrHigherRecognition equalConditions coveredArrangement : Bool) : Bool :=
  countyOrHigherRecognition && equalConditions && coveredArrangement
theorem recognitionPriorityIff (countyOrHigherRecognition equalConditions coveredArrangement : Bool) :
    priorityForRecognizedPerson countyOrHigherRecognition equalConditions coveredArrangement = true ↔
    countyOrHigherRecognition = true ∧ equalConditions = true ∧ coveredArrangement = true := by
  simp [priorityForRecognizedPerson, Bool.and_eq_true, and_assoc]
example : priorityForRecognizedPerson true true true = true := by decide
example : priorityForRecognizedPerson true false true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市见义勇为人员奖励和保护条例»
