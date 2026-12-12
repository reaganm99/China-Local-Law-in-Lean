import LocalLaw.Calendar

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文 · 末条
第五十条　本条例自2026年9月1日起施行。
-/

namespace LocalLaw.«长春市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«长春市».Commencement
