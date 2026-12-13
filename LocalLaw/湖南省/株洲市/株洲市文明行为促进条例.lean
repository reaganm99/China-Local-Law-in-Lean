import Std

/- 《株洲市文明行为促进条例》
株洲市人民代表大会常务委员会 · 索引公布日 2024-10-25，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
-/

namespace LocalLaw.«湖南省».«株洲市».«株洲市文明行为促进条例»

/- 原文
第二条　文明行为促进工作坚持党委领导、政府推动、社会协同、公众参与，遵循法治与德治相结合、倡导与治理相结合、激励与惩戒相结合的原则。
-/

/- 文明行为促进工作的参与原则。用两组条件核对党委领导、政府推动、社会协同和公众参与。 -/
def article2 (partyLeadershipAndGovernmentSupport socialCoordinationAndPublicParticipation : Bool) : Bool :=
  partyLeadershipAndGovernmentSupport && socialCoordinationAndPublicParticipation

theorem participationPrinciplesRequireSocietyAndPublic : article2 true false = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 false true = false := by decide

end LocalLaw.«湖南省».«株洲市».«株洲市文明行为促进条例»
