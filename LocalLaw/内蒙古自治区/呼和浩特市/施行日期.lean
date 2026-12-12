import LocalLaw.Calendar

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文 · 末条
第三十条　本条例自2026年10月15日起施行。
-/

namespace LocalLaw.«呼和浩特市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«呼和浩特市».Commencement
