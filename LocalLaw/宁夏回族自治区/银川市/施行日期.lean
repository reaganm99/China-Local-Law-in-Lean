import LocalLaw.Calendar

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文 · 末条
第二十二条　本条例自2026年12月5日起施行。
-/

namespace LocalLaw.«银川市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261205 day

theorem boundary : ¬ started 20261204 ∧ started 20261205 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«银川市».Commencement
