import LocalLaw.Calendar

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文 · 末条
第二十八条　本条例自2025年4月1日起施行。
-/

namespace LocalLaw.«商洛市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250401 day

theorem boundary : ¬ started 20250331 ∧ started 20250401 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«商洛市».Commencement
