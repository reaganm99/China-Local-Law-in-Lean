import LocalLaw.Calendar

/- 《郴州市翠江保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7
原文 · 末条
第十三条　本规定自2026年5月1日起施行。
-/

namespace LocalLaw.«郴州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«郴州市».Commencement
