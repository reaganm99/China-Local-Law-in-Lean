import Std

/- 《黄石市矿山生态修复条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市矿山生态修复条例»

/- 原文
第十八条　历史遗留废弃矿山的生态修复按项目实施管理，执行项目法人责任制、招投标制、工程监理制、质量验收和责任追究制等。
-/

/- 历史遗留废弃矿山的生态修复。按项目管理，并执行条文列举的五项制度。 -/
def meetsListedRestorationRequirements
    (projectBased legalPerson tender supervision acceptance accountability : Bool) : Bool :=
  projectBased && legalPerson && tender && supervision && acceptance && accountability

theorem listedRestorationRequirementsIncludeAllSystems
    (projectBased legalPerson tender supervision acceptance accountability : Bool)
    (h : meetsListedRestorationRequirements
      projectBased legalPerson tender supervision acceptance accountability = true) :
    projectBased = true ∧ legalPerson = true ∧ tender = true ∧
      supervision = true ∧ acceptance = true ∧ accountability = true := by
  simpa [meetsListedRestorationRequirements, Bool.and_eq_true, and_assoc] using h

example : meetsListedRestorationRequirements true true true true true true = true := by decide
example : meetsListedRestorationRequirements true true true false true true = false := by decide

end LocalLaw.«湖北省».«黄石市».«黄石市矿山生态修复条例»
