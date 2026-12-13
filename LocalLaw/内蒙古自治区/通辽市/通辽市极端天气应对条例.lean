import Std

/- 《通辽市极端天气应对条例》
通辽市人民代表大会常务委员会 · 索引公布日 2022-09-30，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市极端天气应对条例»

/- 原文
第四条　市、旗县级人民政府统一领导本行政区域内极端天气应对工作，将极端天气应对纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。
-/

/- 市和旗县级政府的规划及预算职责。市、旗县级政府统一领导本行政区域内极端天气应对，将应对纳入本级发展规划，并将所需经费纳入本级财政预算。 -/
def fulfillsLeadershipPlanningBudget
    (localLeadership ownLevelPlanning ownLevelBudget : Bool) : Bool :=
  localLeadership && ownLevelPlanning && ownLevelBudget

theorem leadershipPlanningAndBudget (localLeadership ownLevelPlanning ownLevelBudget : Bool)
    (fulfilled : fulfillsLeadershipPlanningBudget localLeadership ownLevelPlanning ownLevelBudget = true) :
    localLeadership = true ∧ ownLevelPlanning = true ∧ ownLevelBudget = true := by
  simpa [fulfillsLeadershipPlanningBudget, and_assoc] using fulfilled

example : fulfillsLeadershipPlanningBudget true true true = true := rfl
example : fulfillsLeadershipPlanningBudget true true false = false := rfl
example : fulfillsLeadershipPlanningBudget true false true = false := rfl

/- 原文
第六条　苏木乡镇人民政府、街道办事处负责极端天气先期处置、基层动员、抗灾自救、灾情调查等应对工作，健全极端天气应对网格机制，明确极端天气应对机构和人员，协助专业应急救援队伍开展救援。
-/

/- 基层网格机制和机构人员职责。苏木乡镇人民政府、街道办事处应健全极端天气应对网格机制，并明确极端天气应对机构和人员。 -/
def fulfillsGridOrganization (gridMechanism assignedOffice assignedPersonnel : Bool) : Bool :=
  gridMechanism && assignedOffice && assignedPersonnel

theorem gridAndOfficeStillRequirePersonnel (assignedPersonnel : Bool) :
    fulfillsGridOrganization true true assignedPersonnel = assignedPersonnel := rfl

example : fulfillsGridOrganization true true true = true := rfl
example : fulfillsGridOrganization true true false = false := rfl
example : fulfillsGridOrganization true false true = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市极端天气应对条例»
