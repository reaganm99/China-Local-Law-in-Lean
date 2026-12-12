import Std

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2009-09-28，施行日 2009-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例»

/- 原文
第九条　常委会听取和审议专项工作报告的年度计划在主任会议通过之日起五日内，由办事机构印发本级人大常委会组成人员和人大代表，以书面形式通知报告机关，并通过常委会公报、网站和其他新闻媒体向社会公布。
-/

/- 年度计划通过后的印发、通知和公布。主任会议通过后五日内，办事机构须印发给常委会组成人员和人大代表，以书面形式通知报告机关，并通过常委会公报、网站和其他新闻媒体公布。 -/
def annualPlanDissemination (daysSinceApproval : Nat)
    (officeActed membersReceived deputiesReceived writtenNotice gazette website otherMedia : Bool) : Bool :=
  decide (daysSinceApproval ≤ 5) && officeActed && membersReceived && deputiesReceived &&
    writtenNotice && gazette && website && otherMedia

theorem annualPlanRequiresWrittenNotice (days : Nat) :
    annualPlanDissemination days true true true false true true true = false := by
  simp [annualPlanDissemination]

example : annualPlanDissemination 5 true true true true true true true = true := by decide
example : annualPlanDissemination 6 true true true true true true true = false := by decide
example : annualPlanDissemination 4 true true true true true false true = false := by decide

/- 原文
第十四条　常委会召开全体会议听取"一府两院"的专项工作报告。
人民政府的专项工作报告由其负责人向本级人大常委会报告；专项工作报告内容仅涉及一个部门工作的，人民政府可以委托该部门主要负责人报告。
人民法院、人民检察院的专项工作报告，由院长、检察长向本级人大常委会报告；院长、检察长因故不能报告的，可以委托副院长、副检察长报告。
-/

/- 常委会全体会议听取专项工作报告时的报告人员。政府由其负责人报告，或在仅涉及一个部门时委托该部门主要负责人；法院和检察院由院长和检察长分别报告，因故不能报告时可分别委托对应副职。 -/
inductive ReportingBody where
  | government | court | procuratorate

inductive ReportingRole where
  | governmentLeader | departmentHead | courtPresident | courtVicePresident
  | chiefProcurator | deputyChiefProcurator

def eligibleReporter (body : ReportingBody) (role : ReportingRole)
    (delegated singleDepartment principalUnable : Bool) : Bool :=
  match body, role with
  | .government, .governmentLeader => true
  | .government, .departmentHead => delegated && singleDepartment
  | .court, .courtPresident => true
  | .court, .courtVicePresident => delegated && principalUnable
  | .procuratorate, .chiefProcurator => true
  | .procuratorate, .deputyChiefProcurator => delegated && principalUnable
  | _, _ => false

theorem courtDeputyRequiresDelegationAndAbsence (delegated principalUnable : Bool) :
    eligibleReporter .court .courtVicePresident delegated false principalUnable = true ↔
      delegated = true ∧ principalUnable = true := by simp [eligibleReporter]

example : eligibleReporter .government .departmentHead true true false = true := by decide
example : eligibleReporter .government .departmentHead true false false = false := by decide
example : eligibleReporter .procuratorate .deputyChiefProcurator true false true = true := by decide
example : eligibleReporter .court .courtVicePresident true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例»
