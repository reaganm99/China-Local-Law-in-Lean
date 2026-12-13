import Std

/- 《晋城市全域旅游促进条例》
晋城市人民代表大会常务委员会 · 索引公布日 2024-04-25，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市全域旅游促进条例»

/- 原文
第三条　发展全域旅游应当坚持政府引导、社会参与、全域统筹、产业融合、共建共享、创新示范的原则，发挥资源优势，突出地方特色，实现社会效益、经济效益和生态效益相统一。
-/

/- 全域旅游发展原则。核对六项原则和三类效益的统筹 -/
def tourismDevelopmentAligned
    (governmentGuidance socialParticipation regionalCoordination industryIntegration
      jointDevelopmentAndSharing innovationDemonstration usesResourceStrengths
      localCharacter socialBenefits economicBenefits ecologicalBenefits
      harmonizesBenefits : Bool) : Prop :=
  governmentGuidance = true ∧ socialParticipation = true ∧
    regionalCoordination = true ∧ industryIntegration = true ∧
    jointDevelopmentAndSharing = true ∧ innovationDemonstration = true ∧
    usesResourceStrengths = true ∧ localCharacter = true ∧ socialBenefits = true ∧
    economicBenefits = true ∧ ecologicalBenefits = true ∧ harmonizesBenefits = true

theorem developmentIncludesEcologyAndSharing
    {guidance participation coordination integration sharing innovation resources
      regionalCharacter social economic ecology harmony : Bool}
    (h : tourismDevelopmentAligned guidance participation coordination integration
      sharing innovation resources regionalCharacter social economic ecology harmony) :
    ecology = true ∧ sharing = true := by
  unfold tourismDevelopmentAligned at h
  exact ⟨h.2.2.2.2.2.2.2.2.2.2.1, h.2.2.2.2.1⟩

example : tourismDevelopmentAligned true true true true true true
    true true true true true true := by
  unfold tourismDevelopmentAligned
  decide

example : ¬ tourismDevelopmentAligned true true true true true true
    true true true true false true := by
  unfold tourismDevelopmentAligned
  decide

/- 原文
第三十五条　市、县（市、区）人民政府文化和旅游主管部门应当会同公安、交通运输等部门在通往景区景点的道路设置旅游指示标识，并根据需要及时更新、增补。
设置旅游指示标识应当位置科学、布局合理、指向清晰，符合相关标准和规范。
-/

/- 通往景区景点道路的旅游指示标识。核对标识的位置、布局、指向、规范及按需及时更新增补 -/
def touristSignsCompliant
    (suitableLocation reasonableLayout clearDirection meetsStandards
      needsUpdateOrAddition timelyUpdateOrAddition : Bool) : Prop :=
  suitableLocation = true ∧ reasonableLayout = true ∧
    clearDirection = true ∧ meetsStandards = true ∧
    (needsUpdateOrAddition = true → timelyUpdateOrAddition = true)

theorem touristSignsRequireNeededUpdates
    {location layout direction standards needs timely : Bool}
    (h : touristSignsCompliant location layout direction standards needs timely)
    (needed : needs = true) : timely = true :=
  h.2.2.2.2 needed

example : touristSignsCompliant true true true true false false := by
  unfold touristSignsCompliant
  decide

example : ¬ touristSignsCompliant true true true true true false := by
  unfold touristSignsCompliant
  decide

end LocalLaw.«山西省».«晋城市».«晋城市全域旅游促进条例»
