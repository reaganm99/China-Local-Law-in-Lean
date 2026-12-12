import Std

/- 《宁波市慈善事业促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2024-12-26，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市慈善事业促进条例»

/- 原文
第三条　市和区（县、市）人民政府应当将慈善事业纳入国民经济和社会发展规划纲要，统筹、协调、督促和指导有关部门做好慈善事业的扶持发展和规范管理工作，制定相关政策措施，建立健全由民政部门牵头、相关单位参加的慈善工作协调机制，促进慈善事业发展。
-/

/- 慈善工作协调机制。在市和区（县、市）政府建立的协调机制中，民政部门牵头，相关单位参加 -/
def charityCoordinationOrganized (civilAffairsLeads relevantUnitsParticipate : Bool) : Bool :=
  civilAffairsLeads && relevantUnitsParticipate

theorem charityCoordinationRequiresBoth (leads participates : Bool)
    (h : charityCoordinationOrganized leads participates = true) :
    leads = true ∧ participates = true := by
  cases leads <;> cases participates <;> simp_all [charityCoordinationOrganized]

example : charityCoordinationOrganized true true = true := by decide
example : charityCoordinationOrganized true false = false := by decide
example : charityCoordinationOrganized false true = false := by decide

/- 原文
第二十八条　本市建立健全政府救助与慈善帮扶衔接工作机制，推动政府救助与慈善帮扶信息共享、供需对接、资源互补。
民政、残疾人联合会等单位对不符合政府救助条件的困难人员或者政府救助后生活仍有困难的人员，在征得其同意的前提下，应当将有关信息提供给慈善组织。
慈善组织发现可能符合政府救助条件但未获得相应救助的生活困难人员，可以协助其向有关部门提出救助申请。
-/

/- 政府救助信息转介。民政、残联等单位向慈善组织提供有关信息须经本人同意，困难人员不符合政府救助条件或者经政府救助后生活仍有困难 -/
def owesCharityReferral
    (consents ineligibleForGovernmentAid hardshipAfterGovernmentAid : Bool) : Bool :=
  consents && (ineligibleForGovernmentAid || hardshipAfterGovernmentAid)

theorem charityReferralRequiresConsent (ineligible stillInHardship : Bool) :
    owesCharityReferral false ineligible stillInHardship = false := rfl

example : owesCharityReferral true true false = true := by decide
example : owesCharityReferral true false true = true := by decide
example : owesCharityReferral false true true = false := by decide
example : owesCharityReferral true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市慈善事业促进条例»
