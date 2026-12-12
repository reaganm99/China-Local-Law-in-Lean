import Std

/- 《广西壮族自治区法治宣传教育条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-09-28，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区法治宣传教育条例»

/- 原文
第二十六条　充分发挥领导干部带头尊法学法守法用法对全社会的示范带动作用。建立健全领导干部集体学法制度和年度述法制度，县级以上人民政府负责本地区领导干部法治专题培训，领导班子每年应当举办两期以上法治专题讲座。建立领导干部应知应会法律法规清单制度，把尊法学法守法用法情况作为领导班子和领导干部年度考核的重要内容，不断提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力。
-/

/- 领导班子年度法治专题讲座。领导班子每年举办至少两期法治专题讲座。 -/
def annualLectureRequirement (lectures : Nat) : Prop := 2 ≤ lectures

theorem one_lecture_falls_short : ¬ annualLectureRequirement 1 := by
  unfold annualLectureRequirement
  decide

example : annualLectureRequirement 2 := by
  unfold annualLectureRequirement
  decide

example : ¬ annualLectureRequirement 0 := by
  unfold annualLectureRequirement
  decide

/- 原文
第四十二条　县级以上人民政府应当于每年年初向本级人民代表大会常务委员会和上一级人民政府报告上一年度法治宣传教育工作情况，接受监督检查。
县级以上人民代表大会常务委员会应当运用执法检查、听取和审议专项工作报告以及代表视察、专题调研、询问和质询等形式，加强对法治宣传教育工作的监督检查。
上级人民政府应当加强对下级人民政府法治宣传教育工作的调研、指导、督促和检查。
-/

/- 县级以上人民政府年度工作报告。每年年初向本级人大常委会及上一级政府报告上一年度法治宣传教育工作。 -/
def annualReportMeetsRequirements
    (atStartOfYear coversPreviousYear sentToStandingCommittee sentToHigherGovernment : Bool) : Prop :=
  atStartOfYear = true ∧ coversPreviousYear = true ∧
    sentToStandingCommittee = true ∧ sentToHigherGovernment = true

theorem annual_report_reaches_both_recipients
    (atStartOfYear coversPreviousYear sentToStandingCommittee sentToHigherGovernment : Bool)
    (compliant : annualReportMeetsRequirements atStartOfYear coversPreviousYear
      sentToStandingCommittee sentToHigherGovernment) :
    sentToStandingCommittee = true ∧ sentToHigherGovernment = true :=
  compliant.2.2

example : annualReportMeetsRequirements true true true true := by
  unfold annualReportMeetsRequirements
  decide

example : ¬ annualReportMeetsRequirements true true true false := by
  unfold annualReportMeetsRequirements
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区法治宣传教育条例»
