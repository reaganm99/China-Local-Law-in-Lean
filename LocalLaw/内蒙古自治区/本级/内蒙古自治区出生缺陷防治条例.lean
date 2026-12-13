import Std

/- 《内蒙古自治区出生缺陷防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区出生缺陷防治条例»

/- 原文
第十三条　旗县级人民政府民政、卫生健康部门应当建立工作协调机制，整合服务资源，优化服务流程，推动婚姻登记机关与婚前医学检查场所就近或者毗邻设置，加强婚姻登记、婚前医学检查、生育指导等便民服务。
婚姻登记机关应当对办理结婚登记的育龄人员进行出生缺陷防治宣传，引导其参加婚前医学检查。
-/

/- 第一款的部门协作。旗县级人民政府民政、卫生健康部门须建立工作协调机制、整合服务资源、优化服务流程。 -/
def meetsDepartmentCoordinationSteps
    (mechanismEstablished resourcesIntegrated proceduresImproved : Bool) : Bool :=
  mechanismEstablished && resourcesIntegrated && proceduresImproved

theorem departmentCoordinationSteps (proceduresImproved : Bool) :
    meetsDepartmentCoordinationSteps true true proceduresImproved = proceduresImproved := rfl

example : meetsDepartmentCoordinationSteps true true true = true := rfl
example : meetsDepartmentCoordinationSteps true true false = false := rfl
example : meetsDepartmentCoordinationSteps true false true = false := rfl

/- 原文
第十九条　旗县级以上人民政府建立健全新生儿出生缺陷筛查、诊断、治疗、康复一体化工作机制，组织协调有关部门和医疗机构、康复机构，为出生缺陷患儿治疗和早期康复训练提供便利条件。
提供出生缺陷防治服务的医疗机构和康复机构为出生缺陷患儿提供早期康复服务，帮助其恢复或者补偿功能，减轻残疾程度，增强其参与社会生活的能力。
-/

/- 第一款的政府组织职责。旗县级以上人民政府建立健全一体化工作机制，并组织协调有关部门和相关机构。 -/
def meetsGovernmentCoordinationDuties
    (mechanismInPlace coordinationOrganized : Bool) : Bool :=
  mechanismInPlace && coordinationOrganized

theorem governmentCoordinationRequired (coordinationOrganized : Bool) :
    meetsGovernmentCoordinationDuties true coordinationOrganized = coordinationOrganized := rfl

example : meetsGovernmentCoordinationDuties true true = true := rfl
example : meetsGovernmentCoordinationDuties true false = false := rfl
example : meetsGovernmentCoordinationDuties false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区出生缺陷防治条例»
