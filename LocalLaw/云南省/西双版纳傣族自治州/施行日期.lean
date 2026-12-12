import LocalLaw.Calendar

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文 · 末条
第二十三条　本办法自2025年5月1日起施行。
-/

namespace LocalLaw.«西双版纳傣族自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«西双版纳傣族自治州».Commencement
