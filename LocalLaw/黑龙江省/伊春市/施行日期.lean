import LocalLaw.Calendar

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文 · 末条
第二十二条　本条例自2026年8月15日起施行。
-/

namespace LocalLaw.«伊春市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«伊春市».Commencement
