import Std

/- 《白银市城市绿地管理条例》
白银市人民代表大会常务委员会 · 索引公布日 2023-10-20，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市城市绿地管理条例»

/- 原文
第三条　城市绿地管理坚持以人民为中心，贯彻生态优先、适地适绿，政府主导、社会参与，合理规划、建管并重的原则。
-/

/- 城市绿地管理原则。选取政府主导、社会参与两项相结合的治理原则。 -/
def greenSpaceParticipationPrinciple (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation

theorem greenSpaceParticipationPrincipleSpec (leadership : Bool) : greenSpaceParticipationPrinciple leadership false = false := by cases leadership <;> rfl

example : greenSpaceParticipationPrinciple true true = true := by decide
example : greenSpaceParticipationPrinciple true false = false := by decide

/- 原文
第十七条　城市绿地建设应当选用节水耐旱、抗病虫害、耐盐碱的植物，合理搭配乔、灌、花、草，广泛种植市树市花。
城市绿地建设引进植物种类应当按照国家和省有关规定进行检疫。
-/

/- 绿地建设植物搭配。选取乔灌花草搭配与广泛种植市树市花两项要求。 -/
def greenSpacePlantingRequirementsMet (balancedPlanting widelyPlantsCityTreeAndFlower : Bool) : Bool :=
  balancedPlanting && widelyPlantsCityTreeAndFlower

theorem greenSpacePlantingRequirementsMetSpec : greenSpacePlantingRequirementsMet true false = false := rfl

example : greenSpacePlantingRequirementsMet true true = true := by decide
example : greenSpacePlantingRequirementsMet true false = false := by decide

/- 原文
第三十四条　本条例中的绿地分类与国家有关绿地分类标准的调整保持一致。
-/

/- 绿地分类随国家标准调整。用分类版本自然数抽象表示本地和国家采用的分类，二者须一致。 -/
def greenClassificationAligned (localVersion nationalVersion : Nat) : Bool :=
  localVersion == nationalVersion

theorem greenClassificationAlignedSpec (version : Nat) : greenClassificationAligned version (version + 1) = false := by
  simp [greenClassificationAligned]

example : greenClassificationAligned 2 2 = true := by decide
example : greenClassificationAligned 1 2 = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市城市绿地管理条例»
