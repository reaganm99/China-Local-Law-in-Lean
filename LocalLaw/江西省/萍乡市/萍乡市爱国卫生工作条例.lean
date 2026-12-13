import Std

/- 《萍乡市爱国卫生工作条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市爱国卫生工作条例»

/- 原文
第一条　为了加强爱国卫生工作，改善人居环境，形成文明健康、绿色环保的生活方式，预防和控制疾病，提高人民健康水平，推进健康萍乡建设，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 人居环境与生活方式目标。改善人居环境及推动文明健康绿色环保生活方式属于条例目的 -/
def livingEnvironmentAim (improvesHabitat promotesGreenHealthyLiving : Bool) : Bool := improvesHabitat && promotesGreenHealthyLiving
theorem livingEnvironmentAimPositive : livingEnvironmentAim true true = true := by decide
example : livingEnvironmentAim true true = true := by decide
example : livingEnvironmentAim false true = false := by decide

/- 原文
第五条　市、县（区）人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责组织、协调本行政区域内的爱国卫生工作。其主要职责是：
（一）宣传贯彻执行有关爱国卫生工作法律、法规、规章和政策；
（二）制定本行政区域内爱国卫生工作规划、计划和措施；
（三）组织、协调、指导爱国卫生工作，开展爱国卫生工作监督检查和考核评比；
（四）组织动员全社会参加爱国卫生活动和开展全民健康教育活动；
（五）组织实施卫生城镇等创建活动；
（六）推进城乡环境卫生综合治理；
（七）组织开展病媒生物预防控制工作；
（八）完成本级人民政府交办的其他爱国卫生工作。
爱卫会由本级人民政府有关部门和其他有关单位组成，实行成员单位分工负责制，各成员单位及其职责由本级人民政府确定。
爱卫会办公室设在本级人民政府卫生健康主管部门，应当配备专职人员，负责爱卫会日常事务。
-/

/- 末款办公室的日常事务安排。办公室设于本级卫生健康主管部门并配备专职人员 -/
def officeStaffing (withinHealthDepartment fullTimePersonnel : Bool) : Bool := withinHealthDepartment && fullTimePersonnel
theorem officeStaffingPositive : officeStaffing true true = true := by decide
example : officeStaffing true true = true := by decide
example : officeStaffing true false = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市爱国卫生工作条例»


/- 《萍乡市爱国卫生工作条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f577e52ec09a1
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市爱国卫生工作条例».Extra16

/- 原文
第十六条　从事病媒生物预防控制服务的专业机构提供的服务应当符合操作规程，保障人身安全。
-/

/- 专业机构的规范服务和人身保障义务。从事病媒生物预防控制服务的专业机构应依规提供服务并保障人身安全 -/
def vectorControlServiceCompliance (professionalProvider vectorControlService followsApplicableRules protectsPersonalSafety : Bool) : Bool :=
  professionalProvider && vectorControlService && followsApplicableRules && protectsPersonalSafety

theorem vectorControlServiceComplianceBoundary :
    vectorControlServiceCompliance true true true true = true ∧ vectorControlServiceCompliance true true true false = false := by decide

example : vectorControlServiceCompliance true true true true = true := by decide
example : vectorControlServiceCompliance true true true false = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市爱国卫生工作条例».Extra16
