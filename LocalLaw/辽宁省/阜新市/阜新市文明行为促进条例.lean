import Std

/- 《阜新市文明行为促进条例》
阜新市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市文明行为促进条例»

/- 原文
第二十一条　行政执法人员执法过程中应当举止文明得体，执法规范，尊重当事人和利害关系人。
-/

/- 行政执法过程的行为要求。行政执法人员在执法过程中应举止得体、规范执法并尊重当事人和利害关系人 -/
def enforcementConductComplies (inEnforcement courteous standard respectsParty respectsInterested : Bool) : Prop :=
  inEnforcement = true →
    courteous = true ∧ standard = true ∧ respectsParty = true ∧ respectsInterested = true

theorem enforcementRequiresRespectForBoth
    {courteous standard respectsParty respectsInterested : Bool}
    (h : enforcementConductComplies true courteous standard respectsParty respectsInterested) :
    respectsParty = true ∧ respectsInterested = true :=
  (h rfl).2.2

example : enforcementConductComplies true true true true true := by
  unfold enforcementConductComplies
  decide

example : ¬ enforcementConductComplies true true true true false := by
  unfold enforcementConductComplies
  decide

end LocalLaw.«辽宁省».«阜新市».«阜新市文明行为促进条例»
