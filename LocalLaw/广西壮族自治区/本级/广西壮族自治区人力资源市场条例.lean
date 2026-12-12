import Std

/- 《广西壮族自治区人力资源市场条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-03-24，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人力资源市场条例»

/- 原文
第二十八条　经营性人力资源服务机构设立分支机构的，应当自设立登记办理完毕之日起十五日内，书面报告分支机构所在地县级人民政府人力资源社会保障行政部门。
分支机构从事职业中介活动的，县级人民政府人力资源社会保障行政部门不得要求重复申请人力资源服务行政许可。
-/

/- 第一款的分支机构设立书面报告。登记完毕后十五日内书面报告分支机构所在地县级人社部门。 -/
def branchReportCompliant (daysAfterRegistration : Nat) (written localCountyDepartment : Bool) : Prop :=
  daysAfterRegistration ≤ 15 ∧ written = true ∧ localCountyDepartment = true

theorem branchReportRequirements (daysAfterRegistration : Nat) (written localCountyDepartment : Bool)
    (h : branchReportCompliant daysAfterRegistration written localCountyDepartment) :
    daysAfterRegistration ≤ 15 ∧ written = true ∧ localCountyDepartment = true := h

example : branchReportCompliant 15 true true := by unfold branchReportCompliant; decide
example : ¬ branchReportCompliant 16 true true := by unfold branchReportCompliant; decide
example : ¬ branchReportCompliant 5 true false := by unfold branchReportCompliant; decide

/- 原文
第二十九条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自变更登记或者注销登记办理完毕之日起十五日内，书面报告登记地的设区的市或者县级人民政府人力资源社会保障行政部门。
-/

/- 变更或终止经营后的书面报告。名称、住所或法定代表人变更以及终止经营触发报告；期限从相应变更或注销登记办理完毕起算。 -/
inductive RegistrationEvent where
  | nameChange | addressChange | representativeChange | businessTermination | other

def registeredChangeTriggersReport : RegistrationEvent → Prop
  | .nameChange | .addressChange | .representativeChange | .businessTermination => True
  | .other => False

def changeReportCompliant (event : RegistrationEvent) (daysAfterRegistration : Nat)
    (written registrationLocalDepartment : Bool) : Prop :=
  registeredChangeTriggersReport event →
    daysAfterRegistration ≤ 15 ∧ written = true ∧ registrationLocalDepartment = true

theorem registeredChangeRequiresWrittenReport (event : RegistrationEvent) (daysAfterRegistration : Nat)
    (written registrationLocalDepartment : Bool)
    (trigger : registeredChangeTriggersReport event)
    (compliant : changeReportCompliant event daysAfterRegistration written registrationLocalDepartment) :
    daysAfterRegistration ≤ 15 ∧ written = true ∧ registrationLocalDepartment = true :=
  compliant trigger

example : changeReportCompliant .businessTermination 15 true true := by
  unfold changeReportCompliant registeredChangeTriggersReport
  decide
example : ¬ changeReportCompliant .addressChange 4 false true := by
  unfold changeReportCompliant registeredChangeTriggersReport
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区人力资源市场条例»
