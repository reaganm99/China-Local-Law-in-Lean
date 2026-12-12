import LocalLaw.Calendar

/- 《衡阳市养犬管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f1159b8d31b60
原文 · 末条
第十三条　本规定自2026年11月1日起施行。
-/

namespace LocalLaw.«衡阳市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«衡阳市».Commencement
