import LocalLaw.Calendar

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文 · 末条
第四十条　本条例自2026年5月1日起施行。
-/

namespace LocalLaw.«昆明市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«昆明市».Commencement
