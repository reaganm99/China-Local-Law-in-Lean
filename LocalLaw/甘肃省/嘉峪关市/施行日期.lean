import LocalLaw.Calendar

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文 · 末条
第二十四条　本条例自2022年5月1日起施行。
-/

namespace LocalLaw.«嘉峪关市».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20220501 day

theorem boundary : ¬ started 20220430 ∧ started 20220501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«嘉峪关市».Commencement
