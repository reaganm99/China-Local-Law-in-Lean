import Std

/- 《苏州市公路条例》
苏州市人民代表大会常务委员会 · 索引公布日 2012-12-06
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市公路条例»

/- 原文
第六条　市域公路网规划应当根据国道、省道规划和本地实际，由市交通运输主管部门会同规划等行政管理部门编制，报市人民政府批准，并报省交通运输主管部门备案。
县道规划由县级市（区）交通运输主管部门会同规划等行政管理部门编制，经县级市（区）人民政府审定后报市人民政府批准，并报省交通运输主管部门备案。
乡道、村道规划由镇人民政府编制，经县级市（区）人民政府批准后报市交通运输主管部门备案。
-/

/- 乡道、村道规划的编制、批准和备案。由镇人民政府编制，经县级市（区）人民政府批准后，报市交通运输主管部门备案。 -/
def localRoadPlanComplete (townPrepared countyApproved cityTransportFiled : Bool) : Bool :=
  townPrepared && countyApproved && cityTransportFiled

theorem localRoadPlanRequiresCountyApproval (countyApproved : Bool) :
    localRoadPlanComplete true countyApproved true = countyApproved := by
  cases countyApproved <;> rfl

example : localRoadPlanComplete true true true = true := by decide
example : localRoadPlanComplete true false true = false := by decide

/- 原文
第三十条　公路管理机构、收费公路经营管理者，应当通过电台、网站、移动通信、可变情报板、可变限速标志、收费出入口告示牌等设施及时告示运行信息。
-/

/- 公路运行信息的及时告示。公路管理机构和收费公路经营管理者均应当通过适当设施及时告示运行信息。 -/
def roadInformationDutyMet (roadAuthority tollOperator suitableFacility timely : Bool) : Bool :=
  !(roadAuthority || tollOperator) || (suitableFacility && timely)

theorem roadInformationDutyRequiresTimelyNotice (tollOperator timely : Bool) :
    roadInformationDutyMet true tollOperator true timely = timely := by
  cases timely <;> rfl

example : roadInformationDutyMet false true true true = true := by decide
example : roadInformationDutyMet false true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市公路条例»
