import Std

/- 《辽宁省县乡两级人民代表大会选举实施细则》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省县乡两级人民代表大会选举实施细则»

/- 原文
第二十六条　县、区和乡、镇人民代表大会代表实行差额选举，正式代表候选人的人数应当多于应选代表名额三分之一至一倍。
-/

/- 正式代表候选人数量。按应选名额的三分之一至一倍计算候选人增加幅度，以整数不等式表达端点。 -/
def candidateCountAllowed (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem threeSeatsCandidateBounds (candidates : Nat) :
    candidateCountAllowed 3 candidates ↔ 4 ≤ candidates ∧ candidates ≤ 6 := by
  unfold candidateCountAllowed
  omega

example : candidateCountAllowed 3 4 := by
  unfold candidateCountAllowed
  decide

example : ¬ candidateCountAllowed 3 7 := by
  unfold candidateCountAllowed
  decide

/- 原文
第三十一条　流动票箱在使用时至少有两名监票人和一名工作人员负责。
-/

/- 流动票箱人员配置。使用流动票箱时，至少安排两名监票人和一名工作人员。 -/
def mobileBoxStaffed (supervisors workers : Nat) : Prop :=
  2 ≤ supervisors ∧ 1 ≤ workers

theorem oneSupervisorInsufficient (workers : Nat) :
    ¬ mobileBoxStaffed 1 workers := by
  unfold mobileBoxStaffed
  omega

example : mobileBoxStaffed 2 1 := by
  unfold mobileBoxStaffed
  decide

example : ¬ mobileBoxStaffed 3 0 := by
  unfold mobileBoxStaffed
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省县乡两级人民代表大会选举实施细则»
