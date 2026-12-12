import LocalLaw.Calendar

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文 · 末条
第三十六条　本规定自2024年11月10日起施行。
-/

namespace LocalLaw.«三沙市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241110 day

theorem boundary : ¬ started 20241109 ∧ started 20241110 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«三沙市».Commencement
