import Std

/- 《焦作市全域旅游促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2020-11-05，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例»

/- 原文
第三十三条　市、县（市、区)文化和旅游主管部门应当引导旅游经营者发展观光农业、休闲农业、创意农业、户外运动基地、市民农场等乡村旅游业态，开展果蔬采摘、民俗文化、田园观光、科普教育、休闲健身、农事体验、避暑疗养等乡村旅游活动，设计、推广乡村旅游精品线路。
-/

/- 文旅主管部门的乡村旅游引导职责。引导旅游经营者发展乡村旅游业态、开展乡村旅游活动，并设计与推广精品线路。 -/
def ruralTourismGuidanceMet (formats activities routeDesign routePromotion : Bool) : Bool :=
  formats && activities && routeDesign && routePromotion

theorem ruralTourismGuidanceNeedsRoutePromotion (formats activities : Bool) :
    ruralTourismGuidanceMet formats activities true false = false := by
  simp [ruralTourismGuidanceMet]

example : ruralTourismGuidanceMet true true true true = true := by decide
example : ruralTourismGuidanceMet false true true true = false := by decide

/- 原文
第三十四条　市、县（市、区)人民政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地、农产品销售网点等设施，拓展路域旅游服务功能。
-/

/- 依托农村公路建设的列举旅游服务设施。政府应当鼓励和支持依托农村公路建设旅游咨询站点、特色驿站、观景平台、汽车营地和农产品销售网点等设施。本模型仅判断明示列举项目。 -/
def listedRuralRoadProject (usesRuralRoad informationStop themedStop viewpoint carCamp produceOutlet : Bool) : Bool :=
  usesRuralRoad && (informationStop || themedStop || viewpoint || carCamp || produceOutlet)

theorem ruralRoadCampIsListed (informationStop themedStop viewpoint produceOutlet : Bool) :
    listedRuralRoadProject true informationStop themedStop viewpoint true produceOutlet = true := by
  simp [listedRuralRoadProject]

example : listedRuralRoadProject true false false false false true = true := by decide
example : listedRuralRoadProject false false false true false false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市全域旅游促进条例»
