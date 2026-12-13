import Std

/- 《辽宁省职工劳动权益保障条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省职工劳动权益保障条例»

/- 原文
第四十六条　用人单位违反本条例规定的其他行为，法律、法规有规定的，按照有关规定处理。
-/

/- 全条。用人单位的其他违反本条例行为，法律、法规有规定的，按照有关规定处理。 -/
structure ResidualViolationCase where
  otherEmployerViolation : Prop
  lawHasProvision : Prop
  regulationHasProvision : Prop

def mustHandleUnderApplicableProvision (matter : ResidualViolationCase) : Prop :=
  matter.otherEmployerViolation ∧ (matter.lawHasProvision ∨ matter.regulationHasProvision)

theorem residualViolationReferral (matter : ResidualViolationCase) :
    mustHandleUnderApplicableProvision matter ↔
      matter.otherEmployerViolation ∧
        (matter.lawHasProvision ∨ matter.regulationHasProvision) := Iff.rfl

example (matter : ResidualViolationCase) (violation : matter.otherEmployerViolation)
    (provision : matter.regulationHasProvision) :
    mustHandleUnderApplicableProvision matter := ⟨violation, Or.inr provision⟩

example (matter : ResidualViolationCase) (noLaw : ¬ matter.lawHasProvision)
    (noRegulation : ¬ matter.regulationHasProvision) :
    ¬ mustHandleUnderApplicableProvision matter :=
  fun duty => duty.2.elim noLaw noRegulation

end LocalLaw.«辽宁省».«本级».«辽宁省职工劳动权益保障条例»
