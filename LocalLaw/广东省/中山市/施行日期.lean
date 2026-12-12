import LocalLaw.Calendar

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文 · 末条
第二十九条　本条例自2026年5月1日起施行。
-/

namespace LocalLaw.«中山市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«中山市».Commencement
