import LocalLaw.Calendar

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文 · 末条
第二十一条　本办法自2024年7月1日起施行。
-/

namespace LocalLaw.«恩施土家族苗族自治州».Commencement

/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20240701 day

theorem boundary : ¬ started 20240630 ∧ started 20240701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab

end LocalLaw.«恩施土家族苗族自治州».Commencement
