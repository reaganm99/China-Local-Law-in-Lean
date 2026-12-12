import LocalLaw.Calendar

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文 · 末条
第二十四条　本条例自2025年3月1日起施行。
-/

namespace LocalLaw.«平顶山市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250301 day

theorem boundary : ¬ started 20250228 ∧ started 20250301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«平顶山市».Commencement
