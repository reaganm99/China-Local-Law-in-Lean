import LocalLaw.Calendar

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文 · 末条
第十七条　本规定自2025年12月1日起施行。
-/

namespace LocalLaw.«防城港市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«防城港市».Commencement
