import Std

/- 《广西壮族自治区人民代表大会代表视察办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表视察办法»

/- 原文
第八条　集中视察和专题视察活动的具体组织单位应当在视察活动结束后十五日内，向自治区人民代表大会常务委员会提交视察报告。
-/

/- 集中视察和专题视察的视察报告提交。具体组织单位须在活动结束后十五日内向自治区人大常委会提交视察报告。 -/
def centralInspectionReport (daysAfterEnd : Nat) (sentToRegionalCommittee : Bool) : Prop :=
  daysAfterEnd ≤ 15 ∧ sentToRegionalCommittee = true

theorem centralInspectionReportRequirements (days : Nat) (sent : Bool)
    (h : centralInspectionReport days sent) : days ≤ 15 ∧ sent = true :=
  h

example : centralInspectionReport 15 true := by unfold centralInspectionReport; decide
example : ¬ centralInspectionReport 16 true := by unfold centralInspectionReport; decide
example : ¬ centralInspectionReport 12 false := by unfold centralInspectionReport; decide

/- 原文
第九条　代表小组进行视察，由代表小组组长同所在地的设区的市人民代表大会常务委员会研究安排视察的内容、时间以及单位。代表小组应当在视察活动结束后三十日内，向所在地的设区的市人民代表大会常务委员会提交视察报告，并抄送自治区人民代表大会常务委员会代表工作机构。
-/

/- 代表小组视察报告的期限、提交及抄送。代表小组应当在视察结束后三十日内向所在地的设区的市人大常委会提交报告，并抄送自治区人大常委会代表工作机构。 -/
def groupInspectionReport (daysAfterEnd : Nat) (filedWithLocalCity copiedToRegionalOffice : Bool) : Prop :=
  daysAfterEnd ≤ 30 ∧ filedWithLocalCity = true ∧ copiedToRegionalOffice = true

theorem groupInspectionRequiresCopy (days : Nat) (filed copied : Bool)
    (h : groupInspectionReport days filed copied) : copied = true :=
  h.2.2

example : groupInspectionReport 30 true true := by unfold groupInspectionReport; decide
example : ¬ groupInspectionReport 31 true true := by unfold groupInspectionReport; decide
example : ¬ groupInspectionReport 29 true false := by unfold groupInspectionReport; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人民代表大会代表视察办法»
