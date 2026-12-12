import Std

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会执法检查条例»

/- 原文
第八条　年度执法检查计划在主任会议通过之日起五日内，由办事机构印发本级人大常委会组成人员和人民代表大会代表，以书面形式通知“一府一委两院”，并通过常委会公报、网站和其他新闻媒体向社会公布。
主任会议根据需要或者“一府一委两院”的建议，可以对年度执法检查计划作个别调整；作调整的，办事机构应当及时通知常委会组成人员、人大代表和有关机关。
-/

/- 年度执法检查计划印发、通知与公布。主任会议通过后五日内，办事机构须印发给两类人员、书面通知一府一委两院，并通过条例列明渠道向社会公布。 -/
def annualPlanPublished (elapsedDays : Nat)
    (members delegates writtenNotice gazette website otherNewsMedia : Bool) : Prop :=
  elapsedDays ≤ 5 ∧ members = true ∧ delegates = true ∧ writtenNotice = true ∧
    gazette = true ∧ website = true ∧ otherNewsMedia = true

theorem annualPlanPublicationRequirements (elapsedDays : Nat)
    (members delegates writtenNotice gazette website otherNewsMedia : Bool)
    (published : annualPlanPublished elapsedDays members delegates writtenNotice gazette website otherNewsMedia) :
    elapsedDays ≤ 5 ∧ writtenNotice = true ∧ website = true :=
  ⟨published.1, published.2.2.2.1, published.2.2.2.2.2.1⟩

example : annualPlanPublished 5 true true true true true true := by
  unfold annualPlanPublished
  decide

example : ¬ annualPlanPublished 6 true true true true true true := by
  unfold annualPlanPublished
  decide

example : ¬ annualPlanPublished 5 true true false true true true := by
  unfold annualPlanPublished
  decide

/- 原文
第十七条　执法检查报告由执法检查组组长或者其委托的副组长向常委会会议报告。常委会会议审议执法检查报告时，“一府一委两院”应当派有关负责人员到会，听取意见，回答询问。
执法检查报告内容与本年度听取和审议专项工作报告内容关联的，应当将两个报告列入常委会同一次会议议题，先由有关机关报告专项工作情况，执法检查组再报告检查情况，常委会会议一并进行审议。
-/

/- 相关报告的同次会议议程。执法检查报告与本年度听取和审议的专项工作报告内容关联时，须同次会议审议，先报告专项工作，再报告检查情况。 -/
def linkedReportAgenda (related sameMeeting specialReportFirst reviewedTogether : Bool) : Prop :=
  related = true → sameMeeting = true ∧ specialReportFirst = true ∧ reviewedTogether = true

theorem linkedReportsRejectReversedOrder (sameMeeting reviewedTogether : Bool) :
    ¬ linkedReportAgenda true sameMeeting false reviewedTogether := by
  intro agenda
  cases (agenda rfl).2.1

example : linkedReportAgenda true true true true := by
  unfold linkedReportAgenda
  decide

example : ¬ linkedReportAgenda true false true true := by
  unfold linkedReportAgenda
  decide

example : linkedReportAgenda false false false false := by
  unfold linkedReportAgenda
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会执法检查条例»
