import LocalLaw.Calendar

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文 · 末条
第二十六条　本条例自2025年2月1日起施行。
-/

namespace LocalLaw.«伊犁哈萨克自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250201 day

theorem boundary : ¬ started 20250131 ∧ started 20250201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«伊犁哈萨克自治州».Commencement
