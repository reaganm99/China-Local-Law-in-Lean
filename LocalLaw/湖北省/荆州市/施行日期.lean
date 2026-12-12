import LocalLaw.Calendar

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文 · 末条
第三十六条　本条例自2023年3月1日起施行。
-/

namespace LocalLaw.«荆州市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230301 day

theorem boundary : ¬ started 20230228 ∧ started 20230301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«荆州市».Commencement
