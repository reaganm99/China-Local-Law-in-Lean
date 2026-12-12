import LocalLaw.Calendar

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文 · 末条
第二十九条　本条例自2026年6月13日起施行。
-/

namespace LocalLaw.«荆门市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260613 day

theorem boundary : ¬ started 20260612 ∧ started 20260613 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«荆门市».Commencement
