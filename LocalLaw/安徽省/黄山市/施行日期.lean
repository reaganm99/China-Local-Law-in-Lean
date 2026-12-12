import LocalLaw.Calendar

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文 · 末条
第二十八条　本条例自2025年9月1日起施行。
-/

namespace LocalLaw.«黄山市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250901 day

theorem boundary : ¬ started 20250831 ∧ started 20250901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«黄山市».Commencement
