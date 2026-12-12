import LocalLaw.Calendar

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文 · 末条
第十七条　本规定自2026年9月1日起施行。
-/

namespace LocalLaw.«湘潭市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«湘潭市».Commencement
