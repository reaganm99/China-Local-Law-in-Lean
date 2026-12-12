import LocalLaw.Calendar

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文 · 末条
第三十条　本条例自2026年6月5日起施行。
-/

namespace LocalLaw.«安庆市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260605 day

theorem boundary : ¬ started 20260604 ∧ started 20260605 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«安庆市».Commencement
