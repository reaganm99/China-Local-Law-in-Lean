import LocalLaw.Calendar

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文 · 末条
第十七条　本规定自2026年2月1日起施行。
-/

namespace LocalLaw.«益阳市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«益阳市».Commencement
