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


/- 《通辽市极端天气应对条例》
通辽市人民代表大会常务委员会 · 索引公布日 2022-09-30，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市极端天气应对条例».Extra18

/- 原文
第十八条　极端天气灾害发生后，市、旗县级人民政府可以采取下列应急处置措施：
（一）组织营救受灾人员，启用应急避难场所，转移安置受灾群众，打通抢险救灾通道，实施医疗救护、卫生防疫、生态环境保护以及其他保障措施；
（二）保障食品、饮用水、衣物、帐篷、燃料等基本生活必需品的供应；
（三）标明危险区域，封锁危险场所，划定警戒区，实行交通运输管制以及其他控制措施；
（四）组织修建抢险救灾临时工程，清除影响抢险救灾的障碍物；
（五）组织抢修道路、通信、供电、供水、排水、供气、供热等基础设施；
（六）强排低洼地段、地下设施、雨水管网的积水；
（七）组织社会力量参与清除冰雪等抢险救灾活动；
（八）依法征用组织、个人的车辆、器材或者其他物资；
（九）依法从严惩处囤积居奇、哄抬物价、制假售假等扰乱市场秩序的行为，稳定市场价格，维护市场秩序；
（十）依法从严惩处哄抢财物、干扰破坏应急处置工作等扰乱社会秩序的行为，维护社会治安；
（十一）其他应急处置措施。
-/

/- 灾害后法定征用主体及权限。极端天气灾害发生后，市或旗县政府可以依法征用组织个人的车辆器材或其他物资 -/
def extremeWeatherEmergencyRequisition (extremeWeatherDisasterOccurred municipalOrBannerCountyGovernment listedRequisitionProperty statutoryAuthority : Bool) : Bool :=
  extremeWeatherDisasterOccurred && municipalOrBannerCountyGovernment && listedRequisitionProperty && statutoryAuthority

theorem extremeWeatherEmergencyRequisitionBoundary :
    extremeWeatherEmergencyRequisition true true true true = true ∧ extremeWeatherEmergencyRequisition true true true false = false := by decide

example : extremeWeatherEmergencyRequisition true true true true = true := by decide
example : extremeWeatherEmergencyRequisition true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市极端天气应对条例».Extra18
