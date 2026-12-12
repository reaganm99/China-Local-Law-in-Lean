import Std

/- 《苏州市安全生产条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市安全生产条例»

/- 原文
第六条　市、县级市（区）人民政府的安全生产委员会负责研究部署、统筹协调、推动解决本行政区域安全生产工作的重大事项和重大问题，研究各成员单位的职责分工。安全生产委员会办公室设在同级应急管理部门，承担安全生产委员会日常工作，依法履行指导协调、监督检查、巡查考核等职责。
-/

/- 同级机构设置及职责。市、县级市和区的安全生产委员会办公室设在同级应急管理部门，并承担委员会日常工作及指导协调、监督检查和巡查考核 -/
inductive AdministrativeLevel where
  | city | countyLevelCity | district
  deriving DecidableEq

inductive OfficeTask where
  | dailyWork | guidanceAndCoordination | supervisionAndInspection | patrolAndAssessment
  deriving DecidableEq

def officeTasks (committeeLevel emergencyDepartmentLevel : AdministrativeLevel) : List OfficeTask :=
  if committeeLevel = emergencyDepartmentLevel then
    [.dailyWork, .guidanceAndCoordination, .supervisionAndInspection, .patrolAndAssessment]
  else []

theorem officeTasksAtSameLevel (level : AdministrativeLevel) (task : OfficeTask) :
    task ∈ officeTasks level level := by
  cases task <;> simp [officeTasks]

example : OfficeTask.dailyWork ∈ officeTasks .district .district := by decide
example : OfficeTask.patrolAndAssessment ∉ officeTasks .city .district := by decide

/- 原文
第四十五条　市、县级市（区）人民政府及其负有安全生产监督管理职责的部门应当建立健全生产安全事故警示教育工作机制，对行业、领域的典型事故、重特大事故或者有较大社会影响的事故开展警示教育，通过安全提示、全面排查、专项整治等措施，防止发生类似事故。
-/

/- 事故警示教育启动条件。市、县级市（区）政府及其有关监督管理部门对行业、领域典型事故、重特大事故或者有较大社会影响的事故开展警示教育 -/
def requiresWarningEducation (typical majorOrEspeciallyMajor substantialSocialImpact : Bool) : Bool :=
  typical || majorOrEspeciallyMajor || substantialSocialImpact

theorem socialImpactSufficesForWarningEducation (typical majorOrEspeciallyMajor : Bool) :
    requiresWarningEducation typical majorOrEspeciallyMajor true = true := by
  simp [requiresWarningEducation]

example : requiresWarningEducation false true false = true := by decide
example : requiresWarningEducation false false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市安全生产条例»
