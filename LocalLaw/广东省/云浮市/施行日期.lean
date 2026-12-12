import LocalLaw.Calendar

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文 · 末条
第四十条　本条例自2026年4月15日起施行。
-/

namespace LocalLaw.«云浮市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260415 day

theorem boundary : ¬ started 20260414 ∧ started 20260415 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«云浮市».Commencement
