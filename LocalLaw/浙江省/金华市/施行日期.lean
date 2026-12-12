import LocalLaw.Calendar

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文 · 末条
第三十三条　本条例自2026年11月7日起施行。
-/

namespace LocalLaw.«金华市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261107 day

theorem boundary : ¬ started 20261106 ∧ started 20261107 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«金华市».Commencement
