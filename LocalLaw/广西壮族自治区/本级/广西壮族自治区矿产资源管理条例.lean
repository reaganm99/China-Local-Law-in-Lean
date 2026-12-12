import Std

/- 《广西壮族自治区矿产资源管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区矿产资源管理条例»

/- 原文
第十六条　探矿权人完成勘查项目后，必须编写勘查报告。供矿山建设使用的一般大型、中型、小型矿床勘查报告和供中型、小型水源地建设使用的地下水勘查报告，由自治区矿产储量审批机构审批。
矿产储量审批机构应当自收到大中型勘查报告之日起6个月内，小型勘查报告之日起3个月内作出批复。
未经审批的勘查报告不得作为矿山建设设计的依据。
-/

/- 自治区矿产储量审批机构收到适用范围内的勘查报告后的批复期限。大型和中型报告在收到后6个月内批复，小型报告在收到后3个月内批复；模型以离散月数核对上限。 -/
inductive SurveyReportScale where
  | large
  | medium
  | small

def surveyReportReplyDeadline : SurveyReportScale → Nat
  | .large | .medium => 6
  | .small => 3

def timelySurveyReportReply (scale : SurveyReportScale) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ surveyReportReplyDeadline scale

theorem smallSurveyReport_fourMonthsLate : ¬ timelySurveyReportReply .small 4 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide

example : timelySurveyReportReply .medium 6 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide
example : ¬ timelySurveyReportReply .large 7 := by
  unfold timelySurveyReportReply surveyReportReplyDeadline
  decide

/- 原文
第二十六条　采矿许可证有效期，按照矿山建设规模确定：大型以上的，采矿许可证有效期最长为30年；中型的，采矿许可证有效期最长为20年；小型的，采矿许可证有效期最长为10年。采矿许可证有效期满，需要继续采矿的，采矿权人应当在采矿许可证有效期届满的30日前，到原发证机关办理延续登记手续。发证机关应在接到报告之日起15日内审批完毕。
采矿权人逾期不办理延续登记手续的，采矿许可证自行废止。
-/

/- 采矿许可证有效期上限。按矿山建设规模，大型以上最长30年，中型最长20年，小型最长10年；本模型仅核对首句的有效期上限。 -/
inductive MineScale where
  | largeOrAbove
  | medium
  | small

def miningLicenseYearLimit : MineScale → Nat
  | .largeOrAbove => 30
  | .medium => 20
  | .small => 10

def withinMiningLicenseTerm (scale : MineScale) (years : Nat) : Prop :=
  years ≤ miningLicenseYearLimit scale

theorem miningLicense_twentyYearBoundary :
    withinMiningLicenseTerm .medium 20 ∧ ¬ withinMiningLicenseTerm .small 20 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide

example : withinMiningLicenseTerm .largeOrAbove 30 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide
example : ¬ withinMiningLicenseTerm .medium 21 := by
  unfold withinMiningLicenseTerm miningLicenseYearLimit
  decide

/- 原文
第二十八条　采矿权人在采矿许可证有效期内或者有效期届满，停办、关闭矿山的，应当自决定停办或者关闭矿山之日起30日内，向原发证机关申请办理采矿许可证注销登记手续。发证机关应在接到报告之日起15日内审批完毕。
-/

/- 停办或关闭矿山后的采矿许可证注销流程。采矿权人应在停止或关闭决定作出后30日内向原发证机关申请注销；发证机关应在接到报告后15日内完成审批。 -/
def timelyMineClosureRegistration (daysAfterDecision : Nat) (originalIssuer : Bool)
    (daysAfterReport : Nat) : Prop :=
  daysAfterDecision ≤ 30 ∧ originalIssuer = true ∧ daysAfterReport ≤ 15

theorem mineClosure_boundaryDeadlines : timelyMineClosureRegistration 30 true 15 := by
  unfold timelyMineClosureRegistration
  decide

example : ¬ timelyMineClosureRegistration 31 true 15 := by
  unfold timelyMineClosureRegistration
  decide
example : ¬ timelyMineClosureRegistration 30 true 16 := by
  unfold timelyMineClosureRegistration
  decide
example : ¬ timelyMineClosureRegistration 29 false 14 := by
  unfold timelyMineClosureRegistration
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区矿产资源管理条例»
