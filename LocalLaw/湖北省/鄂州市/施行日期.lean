import LocalLaw.Calendar

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文 · 末条
第三十五条　本条例自2025年12月20日起施行。
-/

namespace LocalLaw.«鄂州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251220 day

theorem boundary : ¬ started 20251219 ∧ started 20251220 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«鄂州市».Commencement
