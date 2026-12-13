import Std

/- 《辽宁省邮政条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省邮政条例»

/- 原文
第七条　非营利性邮政设施建设用地，按照国家有关土地管理的法律、法规予以划拨。
-/

/- 仅核对邮政设施建设用地划拨分支，具体土地管理依据另核。须属于非营利性邮政设施建设用地，适用国家有关土地管理规定。 -/
def allocationRoute (postalFacility constructionUse nonProfit landRulesSatisfied : Bool) : Bool :=
  postalFacility && constructionUse && nonProfit && landRulesSatisfied

theorem profitOutside (a b d : Bool) : allocationRoute a b false d = false := by
  simp [allocationRoute]
example : allocationRoute true true true true = true := rfl
example : allocationRoute true true true false = false := rfl
example : allocationRoute false true true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省邮政条例»
