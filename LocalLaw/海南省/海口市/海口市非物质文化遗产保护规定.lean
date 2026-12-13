import Std

/- 《海口市非物质文化遗产保护规定》
海口市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
-/

namespace LocalLaw.«海南省».«海口市».«海口市非物质文化遗产保护规定»

/- 原文
第三条　非物质文化遗产保护坚持依法保护、守正创新，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与，提升非物质文化遗产系统性保护水平，推动中华优秀传统文化创造性转化、创新性发展。
-/

/- 非物质文化遗产保护原则。记录依法保护、守正创新、保护为主、抢救第一、合理利用、传承发展、政府主导及社会参与。 -/
structure HeritageApproach where
  lawfulProtection : Bool
  preserveIntegrityAndInnovate : Bool
  protectionPrimary : Bool
  rescueFirst : Bool
  reasonableUse : Bool
  transmissionAndDevelopment : Bool
  governmentLeadership : Bool
  publicParticipation : Bool

def followsPrinciples (approach : HeritageApproach) : Bool :=
  approach.lawfulProtection && approach.preserveIntegrityAndInnovate &&
    approach.protectionPrimary && approach.rescueFirst && approach.reasonableUse &&
    approach.transmissionAndDevelopment && approach.governmentLeadership &&
    approach.publicParticipation

theorem protectionRequiresGovernmentAndParticipation (approach : HeritageApproach)
    (agrees : followsPrinciples approach = true) :
    approach.governmentLeadership = true ∧ approach.publicParticipation = true := by
  simp only [followsPrinciples, Bool.and_eq_true] at agrees
  exact ⟨agrees.1.2, agrees.2⟩

example : followsPrinciples ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : followsPrinciples ⟨true, true, true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«海南省».«海口市».«海口市非物质文化遗产保护规定»
