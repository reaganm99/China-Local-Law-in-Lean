import LocalLaw.Calendar

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文 · 末条
第二十五条　本规定自2026年11月9日起施行。
-/

namespace LocalLaw.«邢台市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261109 day

theorem boundary : ¬ started 20261108 ∧ started 20261109 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«邢台市».Commencement
