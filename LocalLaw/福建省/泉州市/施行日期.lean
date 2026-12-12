import LocalLaw.Calendar

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文 · 末条
第五十六条　本条例自2026年8月20日起施行。
-/

namespace LocalLaw.«泉州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260820 day

theorem boundary : ¬ started 20260819 ∧ started 20260820 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«泉州市».Commencement
