import Std

/- 《南昌市制定地方性法规条例》
南昌市人民代表大会 · 国家库快照版本 4028abcc612777930161281beea65d06
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市制定地方性法规条例»

/- 原文
第六十一条　地方性法规的名称一般分为条例、规定、办法、实施办法和规则。
-/

/- 地方性法规的一般名称。通常按条例、规定、办法、实施办法或规则命名 -/
def nanchangLocalLegislationTitle (localLegislation ordinance provision measure implementationMeasure rule : Bool) : Bool :=
  localLegislation && (ordinance || provision || measure || implementationMeasure || rule)

theorem nanchangLocalLegislationTitleBoundary :
    nanchangLocalLegislationTitle true true true true true true = true ∧ nanchangLocalLegislationTitle false true true true true true = false := by decide

example : nanchangLocalLegislationTitle true true true true true true = true := by decide
example : nanchangLocalLegislationTitle false true true true true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市制定地方性法规条例»
