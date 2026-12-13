import Std

/- 《盐城市畜禽养殖污染防治条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市畜禽养殖污染防治条例»

/- 原文
第十一条　任何单位和个人有权向生态环境部门和其他负有监督管理职责的部门举报畜禽养殖污染行为，接受举报的部门应当及时受理、查处并向举报人反馈有关情况。
-/

/- 畜禽养殖污染举报处理。接受举报的部门应当及时受理、查处，并向举报人反馈有关情况。 -/
def reportHandlingCompliant (received timelyAccepted investigated feedback : Bool) : Bool :=
  !received || (timelyAccepted && investigated && feedback)

theorem missingFeedbackFails (timelyAccepted investigated : Bool) :
    reportHandlingCompliant true timelyAccepted investigated false = false := by
  cases timelyAccepted <;> cases investigated <;> decide

example : reportHandlingCompliant true true true true = true := by decide
example : reportHandlingCompliant true true false true = false := by decide

/- 原文
第十四条　农业农村部门编制畜禽养殖业发展规划，报本级人民政府批准实施。畜禽养殖业发展规划应当坚持生态优先，统筹考虑环境承载能力以及畜禽养殖污染防治要求，科学确定畜禽养殖的品种、规模、总量。
-/

/- 畜禽养殖业发展规划。农业农村部门编制的规划报本级人民政府批准实施，规划坚持生态优先，统筹考虑环境承载能力和污染防治要求，并科学确定品种、规模和总量。 -/
def livestockPlanCompliant
    (approved ecologyFirst capacityConsidered pollutionConsidered
     varietiesDetermined scaleDetermined totalDetermined : Bool) : Bool :=
  approved && ecologyFirst && capacityConsidered && pollutionConsidered &&
    varietiesDetermined && scaleDetermined && totalDetermined

theorem implementationNeedsLocalApproval
    (ecologyFirst capacityConsidered pollutionConsidered
     varietiesDetermined scaleDetermined totalDetermined : Bool) :
    livestockPlanCompliant false ecologyFirst capacityConsidered pollutionConsidered
      varietiesDetermined scaleDetermined totalDetermined = false := by
  rfl

example : livestockPlanCompliant true true true true true true true = true := by decide
example : livestockPlanCompliant true true false true true true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市畜禽养殖污染防治条例»


/- 《盐城市畜禽养殖污染防治条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市畜禽养殖污染防治条例».Extra24

/- 原文
第二十四条　对染疫畜禽以及染疫畜禽粪污、尸体等废弃物，应当按照有关法律、法规以及国家和省有关规定进行无害化处理，不得随意处理。
-/

/- 适用范围与义务。染疫畜禽及其粪污或尸体等废弃物须依规定处理，不得随意处理。 -/
def disposalBreach24 (infectedAnimal infectedAnimalWaste lawfulTreatment arbitraryDisposal : Bool) : Bool :=
  (infectedAnimal || infectedAnimalWaste) && (!lawfulTreatment || arbitraryDisposal)
theorem arbitraryDisposalBreach24 : disposalBreach24 false true false true = true := rfl
example : disposalBreach24 true false false false = true := rfl
example : disposalBreach24 false true true false = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市畜禽养殖污染防治条例».Extra24
