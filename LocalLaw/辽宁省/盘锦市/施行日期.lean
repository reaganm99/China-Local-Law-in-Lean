import LocalLaw.Calendar

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文 · 末条
第三十五条　本条例自2025年12月31日起施行。
-/

namespace LocalLaw.«盘锦市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251231 day

theorem boundary : ¬ started 20251230 ∧ started 20251231 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«盘锦市».Commencement
