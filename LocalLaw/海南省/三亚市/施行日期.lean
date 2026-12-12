import LocalLaw.Calendar

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文 · 末条
第十七条　本规定自2026年6月1日起施行。
-/

namespace LocalLaw.«三亚市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«三亚市».Commencement
