import Std

/- 《山西省军事设施保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-09-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
-/

namespace LocalLaw.«山西省».«本级».«山西省军事设施保护条例»

/- 原文
第五条　县级以上国防动员委员会负责组织指导协调本行政区域军事设施保护工作，建立健全工作协调机制，协调解决军事设施保护工作中的问题。
县级以上人民政府发展改革、工业和信息化、公安、国家安全、民政、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、水行政、农业农村、商务、应急管理、行政审批服务管理和保密等有关部门在各自职责范围内，做好军事设施保护工作。
县级以上国防动员委员会设立办事机构，负责军事设施保护日常工作。
-/

/- 第三款的一般行政职责。县级以上国防动员委员会设立的办事机构负责日常工作 -/
def dailyAdministrativeRemit (countyOrAbove committeeOffice : Bool) : Bool :=
  countyOrAbove && committeeOffice

theorem dailyRemitRequiresOffice (countyOrAbove committeeOffice : Bool)
    (h : dailyAdministrativeRemit countyOrAbove committeeOffice = true) :
    countyOrAbove = true ∧ committeeOffice = true := by
  cases countyOrAbove <;> cases committeeOffice <;> simp [dailyAdministrativeRemit] at *

example : dailyAdministrativeRemit true true = true := by decide
example : dailyAdministrativeRemit false true = false := by decide
example : dailyAdministrativeRemit true false = false := by decide

/- 原文
第八条　保护军事设施是国家机关、军队、社会组织、企业事业单位和公民的共同责任和义务。
禁止任何组织或者个人破坏、危害军事设施。
任何组织或者个人对破坏、危害军事设施的行为，都有权检举和控告。
-/

/- 第三款的检举和控告权。行为属于该款事项时，组织和个人均可行使检举权或控告权 -/
inductive Complainant where
  | organization
  | individual

inductive ComplaintRoute where
  | report
  | accusation
deriving DecidableEq

def mayRaiseComplaint (withinSubjectMatter : Bool) (_ : Complainant)
    (route : Option ComplaintRoute) : Bool :=
  withinSubjectMatter && route.isSome

theorem bothComplaintRoutes (complainant : Complainant) :
    mayRaiseComplaint true complainant (some .report) = true ∧
    mayRaiseComplaint true complainant (some .accusation) = true := by
  cases complainant <;> decide

example : mayRaiseComplaint true .individual (some .accusation) = true := by decide
example : mayRaiseComplaint false .organization (some .report) = false := by decide

end LocalLaw.«山西省».«本级».«山西省军事设施保护条例»
