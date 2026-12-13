import Std

/- 《白银市祖厉河流域水环境保护条例》
白银市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市祖厉河流域水环境保护条例»

/- 原文
第三条　祖厉河流域水环境保护坚持重在保护、要在治理，防治结合、综合施策，协同推进、公众参与的原则。
-/

/- 流域水环境保护原则。选取协同推进和公众参与两项原则。 -/
def watershedParticipationPrinciple (coordinatedAdvancement publicParticipation : Bool) : Bool :=
  coordinatedAdvancement && publicParticipation

theorem watershedParticipationPrincipleSpec : watershedParticipationPrinciple true false = false := rfl

example : watershedParticipationPrinciple true true = true := by decide
example : watershedParticipationPrinciple true false = false := by decide

/- 原文
第二十三条　在祖厉河河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：
（一）采砂、取土、淘金、弃置砂石或者淤泥；
（二）爆破、钻探、挖筑鱼塘；
（三）在河道滩地存放物料、修建厂房或者其他建筑设施；
（四）在河道滩地开采地下资源及进行考古发掘。
-/

/- 河道范围内采砂审批。选取河道管理范围内采砂，涉及其他部门时由水行政主管部门会同有关部门批准。 -/
def sandExtractionNeedsJointApproval (withinManagedRiverArea sandExtraction otherDepartmentsInvolved : Bool) : Bool :=
  withinManagedRiverArea && sandExtraction && otherDepartmentsInvolved

theorem sandExtractionNeedsJointApprovalSpec (inArea extraction : Bool) : sandExtractionNeedsJointApproval inArea extraction false = false := by cases inArea <;> cases extraction <;> rfl

example : sandExtractionNeedsJointApproval true true true = true := by decide
example : sandExtractionNeedsJointApproval true true false = false := by decide

/- 原文
第二十九条　市人民政府、祖厉河流域县级人民政府有关部门应当加强农药、化肥等农业投入品使用总量控制、使用指导和技术服务，推广病虫害绿色防控等先进适用技术，推进农业生产有机废弃物回收利用，加强对农业污染源的监测预警。
-/

/- 农业污染源监测预警。选取相关部门对农业污染源同时开展监测和预警的要求。 -/
def agriculturalPollutionMonitoringDutyMet (monitoring earlyWarning : Bool) : Bool :=
  monitoring && earlyWarning

theorem agriculturalPollutionMonitoringDutyMetSpec (warning : Bool) : agriculturalPollutionMonitoringDutyMet true warning = warning := rfl

example : agriculturalPollutionMonitoringDutyMet true true = true := by decide
example : agriculturalPollutionMonitoringDutyMet true false = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市祖厉河流域水环境保护条例»
