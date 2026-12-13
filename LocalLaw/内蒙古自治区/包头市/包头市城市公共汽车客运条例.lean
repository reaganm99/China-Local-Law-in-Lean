import Std

/- 《包头市城市公共汽车客运条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城市公共汽车客运条例»

/- 原文
第十二条　公安机关交通管理部门、城市管理综合执法部门应当会同城市公共交通主管部门，根据道路条件、实际交通需求和城市公共汽车客运流量等，布设公共汽车专用道及其标志、标线，优化公交通行的交通信号，加强公共汽车专用道的监控管理，提高通行效率。
-/

/- 公交专用道布设与协作。公安交管、城管综合执法部门会同城市公共交通主管部门，综合道路条件、交通需求与公交客流组织公交专用道等工作。 -/
def lanePlanningMeetsListedRequirements
    (trafficPolice urbanEnforcement transitAuthority roadConditions trafficDemand busFlow : Bool) :
    Bool :=
  trafficPolice && urbanEnforcement && transitAuthority && roadConditions && trafficDemand &&
    busFlow

theorem transitAuthorityParticipationRequired :
    lanePlanningMeetsListedRequirements true true false true true true = false := by decide

example : lanePlanningMeetsListedRequirements true true true true true true = true := by decide
example : lanePlanningMeetsListedRequirements true true true true false true = false := by decide

/- 原文
第十五条　城市公共汽车线路站点应当按照统一标准设置站牌、候车亭。
公共汽车站点站牌或者候车亭的设置，由依据本条例规定取得城市公共汽车线路运营权的运营企业提出设置方案，经城市公共交通主管部门征求城市管理、公安机关交通管理等部门意见后，根据具体情况，由运营企业实施。
有条件的城市公共汽车主要站点应当设置盲文站牌或者语音提示电子站牌。
-/

/- 主要公交站点无障碍站牌。具备条件的主要公交站点应当设置盲文站牌或语音提示电子站牌。 -/
def meetsAccessibleSignRule (majorStop feasible brailleSign audioElectronicSign : Bool) :
    Bool :=
  !(majorStop && feasible) || (brailleSign || audioElectronicSign)

theorem audioSignSatisfiesAccessibilityRule :
    meetsAccessibleSignRule true true false true = true := by decide

example : meetsAccessibleSignRule true true true false = true := by decide
example : meetsAccessibleSignRule true true false false = false := by decide
example : meetsAccessibleSignRule true false false false = true := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城市公共汽车客运条例»
