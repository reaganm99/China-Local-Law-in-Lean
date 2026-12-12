import LocalLaw.Calendar

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文 · 末条
第二十九条　本条例自2026年3月11日起施行。
-/

namespace LocalLaw.«甘孜藏族自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260311 day

theorem boundary : ¬ started 20260310 ∧ started 20260311 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«甘孜藏族自治州».Commencement
