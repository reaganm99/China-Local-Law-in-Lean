import LocalLaw.Calendar

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
原文 · 末条
第十二条　本规定自2025年6月1日起施行。
-/

namespace LocalLaw.«常德市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250601 day

theorem boundary : ¬ started 20250531 ∧ started 20250601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«常德市».Commencement
