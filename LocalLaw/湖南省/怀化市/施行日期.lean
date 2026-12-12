import LocalLaw.Calendar

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文 · 末条
第九条　本规定自2026年3月1日起施行。
-/

namespace LocalLaw.«怀化市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«怀化市».Commencement
