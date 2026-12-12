import Std

/- 《天津市人工影响天气管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
-/

namespace LocalLaw.«天津市».«天津市人工影响天气管理条例»

/- 原文
第六条　市和有农业的区人民政府应当将人工影响天气工作纳入本区域国民经济和社会发展规划和计划，人工影响天气工作所需经费应当列入同级财政预算。
-/

/- 规划、计划和同级预算。市人民政府和有农业的区人民政府须将有关工作纳入规划和计划，并将工作经费纳入同级财政预算。 -/
inductive Government where
  | city
  | district (hasAgriculture : Bool)

def weatherFundingReview (government : Government)
    (inDevelopmentPlan inDevelopmentProgram inSameLevelBudget : Bool) : Option Bool :=
  match government with
  | .district false => none
  | _ => some (inDevelopmentPlan && inDevelopmentProgram && inSameLevelBudget)

theorem agriculturalDistrictMissingBudget (inPlan inProgram : Bool) :
    weatherFundingReview (.district true) inPlan inProgram false = some false := by
  cases inPlan <;> cases inProgram <;> rfl

example : weatherFundingReview .city true true true = some true := by decide
example : weatherFundingReview (.district true) true false true = some false := by decide
example : weatherFundingReview (.district false) false false false = none := by decide

end LocalLaw.«天津市».«天津市人工影响天气管理条例»
