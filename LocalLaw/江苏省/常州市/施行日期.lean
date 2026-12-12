import LocalLaw.Calendar

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文 · 末条
第四十八条　本条例自2026年11月1日起施行。
-/

namespace LocalLaw.«常州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«常州市».Commencement
