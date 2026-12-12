import LocalLaw.Calendar

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文 · 末条
第十五条　本规定自2025年10月1日起施行。
-/

namespace LocalLaw.«漳州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«漳州市».Commencement
