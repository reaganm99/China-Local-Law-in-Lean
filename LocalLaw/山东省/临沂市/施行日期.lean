import LocalLaw.Calendar

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文 · 末条
第四十六条　本条例自2026年11月25日起施行。
-/

namespace LocalLaw.«临沂市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261125 day

theorem boundary : ¬ started 20261124 ∧ started 20261125 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«临沂市».Commencement
