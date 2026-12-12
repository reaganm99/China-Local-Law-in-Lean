import LocalLaw.Calendar

/- 《松原市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6e3d7e792297
原文 · 末条
第三十条　本条例自2025年12月15日起施行。
-/

namespace LocalLaw.«松原市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251215 day

theorem boundary : ¬ started 20251214 ∧ started 20251215 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«松原市».Commencement
