import LocalLaw.Calendar

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文 · 末条
第三十七条　本条例自2021年3月1日起施行。
-/

namespace LocalLaw.«延边朝鲜族自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20210301 day

theorem boundary : ¬ started 20210228 ∧ started 20210301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«延边朝鲜族自治州».Commencement
