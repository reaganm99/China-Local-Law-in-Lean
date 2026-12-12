import Std

/- 《新疆维吾尔自治区标准化条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2023-08-03，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区标准化条例»

/- 原文
第十八条　地方标准自批准发布之日起六十日内，由自治区人民政府标准化行政主管部门向国务院标准化行政主管部门备案。
州（市）地方标准，自发布之日起四十日内报自治区人民政府标准化行政主管部门，并由自治区人民政府标准化行政主管部门向国务院标准化行政主管部门备案。
备案材料包括标准发布公告、标准文本及编制说明。
自治区地方标准发布后，州（市）标准化行政主管部门应当废止其发布的相同或者类似地方标准，及时公告废止信息。
-/

/- 州（市）地方标准的发布后报送与备案。州（市）报自治区的期限为发布日起四十日内，自治区向国务院标准化行政主管部门备案的期限为批准发布日起六十日内。 -/
def cityStandardDeadlinesMet (cityReportDays nationalFilingDays : Nat) : Prop :=
  cityReportDays ≤ 40 ∧ nationalFilingDays ≤ 60

theorem lateCitySubmissionFailsDeadlines (cityReportDays nationalFilingDays : Nat)
    (late : 40 < cityReportDays) :
    ¬ cityStandardDeadlinesMet cityReportDays nationalFilingDays := by
  intro met
  exact Nat.not_lt_of_ge met.1 late

example : cityStandardDeadlinesMet 40 60 := by
  unfold cityStandardDeadlinesMet
  decide

example : ¬ cityStandardDeadlinesMet 39 61 := by
  unfold cityStandardDeadlinesMet
  decide

/- 原文
第二十条　地方标准自立项到报批的期限一般不超过十五个月；确有必要延期的，提出立项申请的行政主管部门应当在期限届满六十日前向立项的标准化行政主管部门提出延期申请，延期时间不超过六个月。
起草单位逾期未完成起草任务的，由标准化行政主管部门公告终止制定程序。
-/

/- 地方标准制定期限与延期申请。确有必要延期的，提出立项申请的行政主管部门应于届满至少六十日前向立项的标准化行政主管部门提出申请，延期不超过六个月。 -/
def extensionApplicationMeetsConditions (necessary correctRecipient : Prop)
    (daysBeforeExpiration extensionMonths : Nat) : Prop :=
  necessary ∧ correctRecipient ∧ 60 ≤ daysBeforeExpiration ∧ extensionMonths ≤ 6

theorem extensionRequestedFiftyNineDaysEarlyFails (months : Nat) :
    ¬ extensionApplicationMeetsConditions True True 59 months := by
  intro met
  exact (by decide : ¬ (60 ≤ 59)) met.2.2.1

example : extensionApplicationMeetsConditions True True 60 6 := by
  unfold extensionApplicationMeetsConditions
  decide

example : ¬ extensionApplicationMeetsConditions True True 70 7 := by
  unfold extensionApplicationMeetsConditions
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区标准化条例»
