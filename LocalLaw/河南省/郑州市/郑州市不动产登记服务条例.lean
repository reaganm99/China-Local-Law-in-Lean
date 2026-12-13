import Std

/- 《郑州市不动产登记服务条例》
郑州市人民代表大会常务委员会 · 索引公布日 2022-06-20，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市不动产登记服务条例»

/- 原文
第四条　市、县（市)、区人民政府应当加强对不动产登记服务工作的领导，研究、协调不动产登记服务重大事项，将不动产登记工作所需经费纳入同级财政预算。
-/

/- 市、县（市）、区人民政府。领导登记服务，研究协调重大事项，登记经费列入同级财政预算。 -/
def governmentRegistrationDuties (leadership majorMatterReview coordination sameLevelBudget : Bool) : Bool :=
  leadership && majorMatterReview && coordination && sameLevelBudget

theorem leadershipWithoutBudgetInsufficient (leadership majorMatterReview coordination : Bool) :
    governmentRegistrationDuties leadership majorMatterReview coordination false = false := by
  simp [governmentRegistrationDuties]

example : governmentRegistrationDuties true true true true = true := by decide
example : governmentRegistrationDuties true true false true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市不动产登记服务条例»
