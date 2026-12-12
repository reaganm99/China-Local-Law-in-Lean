import LocalLaw.Calendar

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文 · 末条
第三十二条　本条例自2026年3月1日起施行。
-/

namespace LocalLaw.«淮北市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«淮北市».Commencement
