import LocalLaw.Calendar

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文 · 末条
第五十三条　本条例自2026年6月1日起施行。
-/

namespace LocalLaw.«武汉市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«武汉市».Commencement
