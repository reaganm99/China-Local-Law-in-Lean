import LocalLaw.Calendar

/- 《怒江傈僳族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15
原文 · 末条
第三十二条　本条例自2024年1月1日起施行。
-/

namespace LocalLaw.«怒江傈僳族自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20240101 day

theorem boundary : ¬ started 20231231 ∧ started 20240101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«怒江傈僳族自治州».Commencement
