import Std

/- 《山西省乡村振兴促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-03-26，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1
-/

namespace LocalLaw.«山西省».«本级».«山西省乡村振兴促进条例»

/- 原文
第三十一条　村民委员会、农村集体经济组织等应当在乡镇党委和村党组织的领导下，实行村民自治，发展集体所有制经济，维护农民合法权益，并应当接受村民监督。
-/

/- 村民委员会、农村集体经济组织的村民监督。两类已明列组织在符合本条其他治理要求时，仍须接受村民监督 -/
def article31DutiesFulfilled (townshipLeadership villageLeadership villagersAutonomy
    developsCollectiveEconomy protectsFarmersRights acceptsVillagerSupervision : Bool) : Bool :=
  townshipLeadership && villageLeadership && villagersAutonomy &&
    developsCollectiveEconomy && protectsFarmersRights && acceptsVillagerSupervision

theorem villageGovernanceRequiresVillagerSupervision (accepts : Bool) :
    article31DutiesFulfilled true true true true true accepts = true ↔ accepts = true := by
  cases accepts <;> decide

example : article31DutiesFulfilled true true true true true true = true := by decide
example : article31DutiesFulfilled true true true true true false = false := by decide

/- 原文
第四十八条　街道办事处、居民委员会履行乡村振兴促进工作相关职责的，适用本条例。
-/

/- 街道办事处与居民委员会适用范围。本条将条例适用至履行乡村振兴促进工作相关职责的两类机构 -/
def coveredByArticle48 (isSubdistrictOffice isResidentsCommittee performingRelevantDuties : Bool) : Bool :=
  (isSubdistrictOffice || isResidentsCommittee) && performingRelevantDuties

theorem article48RequiresRuralRevitalizationDuties (office committee : Bool) :
    coveredByArticle48 office committee false = false := by
  simp [coveredByArticle48]

example : coveredByArticle48 false true true = true := by decide
example : coveredByArticle48 true false false = false := by decide
example : coveredByArticle48 false false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省乡村振兴促进条例»
