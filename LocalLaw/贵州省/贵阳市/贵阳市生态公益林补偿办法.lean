import Std

/- 《贵阳市生态公益林补偿办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市生态公益林补偿办法»

/- 原文
第三条　本办法所称的生态公益林，是指以维护和改善生态环境、保护生物多样性和森林资源可持续发展为主体功能，主要发挥生态公益性作用的防护林和特种用途林。
-/

/- 生态公益林的定义。涵盖符合主导功能和公益性要求的防护林和特种用途林。 -/
inductive ForestPurposeClass where
  | protection | specialPurpose | other
def ecologicalPublicForest (forestClass : ForestPurposeClass) (environment biodiversity sustainability primarilyPublicEcological : Bool) : Bool :=
  match forestClass with
  | .other => false
  | _ => environment && biodiversity && sustainability && primarilyPublicEcological
theorem otherForestTypeExcluded (environment biodiversity sustainability publicEcological : Bool) :
    ecologicalPublicForest .other environment biodiversity sustainability publicEcological = false := by rfl
example : ecologicalPublicForest .protection true true true true = true := by decide
example : ecologicalPublicForest .specialPurpose true true true false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市生态公益林补偿办法»
