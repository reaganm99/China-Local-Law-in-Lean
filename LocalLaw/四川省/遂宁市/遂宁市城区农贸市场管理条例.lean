import Std

/- 《遂宁市城区农贸市场管理条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2022-12-06，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市城区农贸市场管理条例»

/- 原文
第六条　市场监管部门是农贸市场管理协调机制的牵头部门，承担农贸市场监督管理的综合协调、考核评价等工作，负责对市场开办者、场内经营者进行登记注册，对农贸市场食品安全、交易秩序等进行监督管理。
商务部门负责制定农贸市场专项规划和建设规范，指导农贸市场建设和改造提升工作。
农业农村部门负责农贸市场动物防疫的监督管理，指导推进农贸市场活禽屠宰点建设。
卫生健康部门负责农贸市场病媒生物预防控制、传染病疫情防控的指导监督。
自然资源和规划部门负责将农贸市场建设统筹纳入国土空间规划，依法保障农贸市场建设用地。
公安机关、市容环境卫生、城管执法、住房城乡建设、生态环境、应急管理、消防救援等部门（机构）按照各自职责，做好农贸市场监督管理工作。
-/

/- 市场监管部门牵头职责。综合协调与考核评价均属牵头职责。 -/
def leadDepartmentWork (coordination evaluation : Bool) : Bool :=
  coordination && evaluation

theorem leadWorkIncludesEvaluation (coordination evaluation : Bool) (h : leadDepartmentWork coordination evaluation = true) :
    evaluation = true := by
  cases coordination <;> cases evaluation <;> simp [leadDepartmentWork] at *

example : leadDepartmentWork true true = true := rfl
example : leadDepartmentWork true false = false := rfl

/- 原文
第十五条　市场开办者应当制定农贸市场食品安全、市容环境卫生、公共安全、经营秩序、传染病疫情防控等经营管理制度，并配备具备相应能力的工作人员。
-/

/- 市场开办者的管理制度和人员。开办者应制定所列经营管理制度并配备具备相应能力的工作人员。 -/
def operatorManagement (systemsEstablished qualifiedStaffAssigned : Bool) : Bool :=
  systemsEstablished && qualifiedStaffAssigned

theorem managementRequiresQualifiedStaff (systemsEstablished qualifiedStaffAssigned : Bool) (h : operatorManagement systemsEstablished qualifiedStaffAssigned = true) :
    qualifiedStaffAssigned = true := by
  cases systemsEstablished <;> cases qualifiedStaffAssigned <;> simp [operatorManagement] at *

example : operatorManagement true true = true := rfl
example : operatorManagement true false = false := rfl

/- 原文
第二十条　市场开办者应当配备传染病疫情防控相关设施设备，加强从业人员健康监测和风险排查，落实环境清洁、消毒、通风等措施。
发生传染病疫情时，市场开办者、场内经营者应当遵守疫情防控规定，服从辖区疫情防控管理，做好农贸市场内的疫情防控工作。
-/

/- 疫情发生时的辖区管理。发生传染病疫情时，市场开办者和场内经营者均应服从辖区疫情防控管理。 -/
def localManagementSatisfied (outbreak operatorComplies vendorComplies : Bool) : Bool :=
  !outbreak || (operatorComplies && vendorComplies)

theorem outbreakRequiresBothPartiesToComply (operatorComplies vendorComplies : Bool)
    (h : localManagementSatisfied true operatorComplies vendorComplies = true) :
    operatorComplies = true ∧ vendorComplies = true := by
  cases operatorComplies <;> cases vendorComplies <;> simp [localManagementSatisfied] at *

example : localManagementSatisfied true true true = true := rfl
example : localManagementSatisfied true true false = false := rfl

end LocalLaw.«四川省».«遂宁市».«遂宁市城区农贸市场管理条例»
