import Std

/- 《平凉市扬尘污染防治条例》
平凉市人民代表大会常务委员会 · 索引公布日 2021-06-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市扬尘污染防治条例»

/- 原文
第四条　扬尘污染防治坚持政府主导、企业主体、公众参与、源头治理、防治结合的原则。
-/

/- 扬尘污染防治基本原则。同时纳入政府主导、企业主体、公众参与、源头治理和防治结合五项原则。 -/
def dustPrinciples (government enterprise publicParticipation sourceControl combinedPrevention : Bool) : Bool :=
  government && enterprise && publicParticipation && sourceControl && combinedPrevention

theorem dustPrinciplesRequirePrevention (government enterprise publicParticipation sourceControl combinedPrevention : Bool) :
    dustPrinciples government enterprise publicParticipation sourceControl combinedPrevention = true →
    sourceControl = true ∧ combinedPrevention = true := by
  simp [dustPrinciples, Bool.and_eq_true]
  intro _ _ _ source combined
  exact ⟨source, combined⟩

example : dustPrinciples true true true true true = true := rfl
example : dustPrinciples true true true false true = false := rfl

end LocalLaw.«甘肃省».«平凉市».«平凉市扬尘污染防治条例»
