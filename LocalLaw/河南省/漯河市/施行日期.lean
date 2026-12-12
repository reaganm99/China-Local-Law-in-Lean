import LocalLaw.Calendar

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文 · 末条
第二十五条　本条例自2026年1月1日起施行。
-/

namespace LocalLaw.«漯河市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«漯河市».Commencement
