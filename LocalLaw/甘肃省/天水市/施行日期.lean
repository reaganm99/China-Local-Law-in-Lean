import LocalLaw.Calendar

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文 · 末条
第二十五条　本条例自2026年10月20日起施行。
-/

namespace LocalLaw.«天水市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261020 day

theorem boundary : ¬ started 20261019 ∧ started 20261020 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«天水市».Commencement
