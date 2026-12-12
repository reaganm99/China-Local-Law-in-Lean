import Std

/- 《浙江省动物防疫条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
-/

namespace LocalLaw.«浙江省».«本级».«浙江省动物防疫条例»

/- 原文
第四条　县级以上人民政府农业农村主管部门主管本行政区域内的动物防疫工作。
县级以上人民政府其他有关部门应当按照各自职责，协同做好动物防疫相关工作。
乡镇人民政府、街道办事处组织群众做好本辖区的动物防疫工作，村（居）民委员会应当予以协助。
-/

/- 本行政区域内的动物防疫行政职责。县级以上农业农村主管部门承担主管职责，同级其他有关部门承担协同职责，乡镇街道负责组织群众，村居委会提供协助 -/
inductive LocalActor where
  | agricultureDepartment | otherRelevantDepartment | townshipOrStreet | villageOrResidentsCommittee
  deriving DecidableEq

inductive Duty where
  | oversee | coordinate | organize | assist
  deriving DecidableEq

def assignedDuty : LocalActor → Duty
  | .agricultureDepartment => .oversee
  | .otherRelevantDepartment => .coordinate
  | .townshipOrStreet => .organize
  | .villageOrResidentsCommittee => .assist

theorem organizeAndAssist :
    assignedDuty .townshipOrStreet = .organize ∧
      assignedDuty .villageOrResidentsCommittee = .assist := by
  exact ⟨rfl, rfl⟩

example : assignedDuty .otherRelevantDepartment = .coordinate := rfl
example : assignedDuty .villageOrResidentsCommittee ≠ .oversee := by decide

/- 原文
第十九条　根据动物检疫工作需要，经设区的市、县（市、区）人民政府同意，动物卫生监督机构可以配备符合规定条件的检疫辅助人员，协助官方兽医实施动物、动物产品检疫。动物检疫辅助人员的具体管理办法，由省农业农村主管部门会同省财政、人力资源社会保障等部门制定。
设区的市、县（市、区）人民政府应当按照国家标准，给予动物检疫辅助人员畜牧兽医医疗卫生津贴等相关待遇。
-/

/- 检疫辅助人员配置的行政条件。配置权限以工作需要、相应政府同意和人员符合规定条件为前提 -/
def mayStaffAssistants (workRequires govtConsent qualified : Bool) : Bool :=
  workRequires && govtConsent && qualified

theorem withoutConsentNoAppointment (workRequires qualified : Bool) :
    mayStaffAssistants workRequires false qualified = false := by
  simp [mayStaffAssistants]

example : mayStaffAssistants true true true = true := by decide
example : mayStaffAssistants true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省动物防疫条例»
