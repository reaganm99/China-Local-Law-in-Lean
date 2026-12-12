import LocalLaw.Calendar

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文 · 末条
第四十五条　本条例自2026年12月3日起施行。
-/

namespace LocalLaw.«泸州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261203 day

theorem boundary : ¬ started 20261202 ∧ started 20261203 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«泸州市».Commencement
