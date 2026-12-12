import LocalLaw.Calendar

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文 · 末条
第三十五条　本条例自2026年10月1日起施行。
-/

namespace LocalLaw.«巴音郭楞蒙古自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«巴音郭楞蒙古自治州».Commencement
