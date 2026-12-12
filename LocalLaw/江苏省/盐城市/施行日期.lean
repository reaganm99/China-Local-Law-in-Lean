import LocalLaw.Calendar

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文 · 末条
第四十八条　本条例自2026年4月1日起施行。
-/

namespace LocalLaw.«盐城市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260401 day

theorem boundary : ¬ started 20260331 ∧ started 20260401 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«盐城市».Commencement
