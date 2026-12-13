import Std

/- 《常德市文明行为促进条例》
常德市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
-/

namespace LocalLaw.«湖南省».«常德市».«常德市文明行为促进条例»

/- 原文
第二条　文明行为促进工作坚持党委领导、政府推动、公众参与，遵循法治与德治、规范与倡导相结合的原则。
-/

/- 工作组织原则。党委领导、政府推动和公众参与均为规定列举的组织原则。 -/
def hasOrganizationPrinciples (partyLeadership governmentPromotion publicParticipation : Bool) : Bool :=
  partyLeadership && governmentPromotion && publicParticipation

theorem participationRequiredForAllThree (leadership promotion : Bool) :
    hasOrganizationPrinciples leadership promotion false = false := by
  cases leadership <;> cases promotion <;> rfl

example : hasOrganizationPrinciples true true true = true := rfl
example : hasOrganizationPrinciples true true false = false := rfl

end LocalLaw.«湖南省».«常德市».«常德市文明行为促进条例»
