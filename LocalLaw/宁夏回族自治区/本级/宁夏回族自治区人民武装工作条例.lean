import Std

/- 《宁夏回族自治区人民武装工作条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 1999-08-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民武装工作条例»

/- 原文
第三十五条　乡、镇、街道和企业事业单位，应当把本单位民兵、预备役日常工作所需经费纳入单位年度财务预算和经费开支计划，以保障民兵、预备役工作的开展。
民兵、预备役部队和国防动员委员会举行重大活动所需经费，由各级人民政府和军事机关共同负担解决。
-/

/- 单位日常工作经费的年度安排。乡、镇、街道和企业事业单位将日常工作所需经费同时列入年度财务预算和经费开支计划。 -/
def dailyFundingIncluded (annualBudget spendingPlan : Bool) : Bool :=
  annualBudget && spendingPlan

theorem annualBudgetAloneInsufficient :
    dailyFundingIncluded true false = false := rfl

example : dailyFundingIncluded true true = true := rfl
example : dailyFundingIncluded false true = false := rfl

/- 原文
第四十条　在人民武装工作中做出显著成绩的单位和个人，由县级以上人民政府、军事机关给予表彰、奖励。
对民兵、预备役基层组织和个人的奖励分为嘉奖，记三等功、二等功、一等功，授予荣誉称号。嘉奖由基层人民武装部决定，记三等功、二等功、一等功和授予荣誉称号分别由县（市、市辖区）人民武装部、预备役部队、军分区和宁夏军区会同地方同级人民政府决定。
-/

/- 第一款的表彰、奖励条件。县级以上人民政府、军事机关给予作出显著成绩的单位和个人表彰、奖励。 -/
inductive RecognitionRecipient where
  | organization
  | individual

def recognitionEligible (recipient : RecognitionRecipient) (significant : Bool) : Bool :=
  match recipient with
  | .organization | .individual => significant

theorem recognitionRequiresSignificantAchievement (recipient : RecognitionRecipient) :
    recognitionEligible recipient true = true ∧ recognitionEligible recipient false = false := by
  cases recipient <;> exact ⟨rfl, rfl⟩

example : recognitionEligible .organization true = true := rfl
example : recognitionEligible .individual false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民武装工作条例»
