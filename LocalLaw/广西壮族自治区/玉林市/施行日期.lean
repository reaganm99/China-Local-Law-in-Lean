import LocalLaw.Calendar

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文 · 末条
第三十四条　本条例自2026年10月1日起施行。
-/

namespace LocalLaw.«玉林市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«玉林市».Commencement
