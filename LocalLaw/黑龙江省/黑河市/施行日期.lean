import LocalLaw.Calendar

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文 · 末条
第三十四条　本条例自2023年6月1日起施行。
-/

namespace LocalLaw.«黑河市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230601 day

theorem boundary : ¬ started 20230531 ∧ started 20230601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«黑河市».Commencement
