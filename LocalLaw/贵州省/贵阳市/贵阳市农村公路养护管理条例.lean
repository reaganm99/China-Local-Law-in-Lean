import Std

/- 《贵阳市农村公路养护管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市农村公路养护管理条例»

/- 原文
第三条　本条例所称农村公路（含公路桥梁、公路隧道和公路渡口），包括县道、乡道、村道和组道及其附属设施。
组道是指除村道以上等级公路外，经省人民政府交通运输主管部门认定并纳入统计，连接村民组之间以及村民组与外部联络的公路。
村内街巷、村民组内连户路、机耕道、单位和个人自行建设并以自用为主的道路等不属于本条例所称的农村公路，县级人民政府可以根据实际需要依法制定养护管理办法。
-/

/- 农村公路分类及组道认定。县道、乡道、村道和符合认定条件的组道纳入，列举的排除道路另行处理。 -/
def qualifiesAsGroupRoad (belowVillageClass recognized recorded connectsGroupsOrOutside : Bool) : Bool :=
  belowVillageClass && recognized && recorded && connectsGroupsOrOutside
def isRuralRoad (excluded countyTownshipOrVillage qualifyingGroup : Bool) : Bool :=
  !excluded && (countyTownshipOrVillage || qualifyingGroup)
theorem unrecordedGroupRoadExcluded (below recognized connects : Bool) :
    qualifiesAsGroupRoad below recognized false connects = false := by
  simp [qualifiesAsGroupRoad]
example : isRuralRoad false false (qualifiesAsGroupRoad true true true true) = true := by decide
example : isRuralRoad true true true = false := by decide

/- 原文
第十一条　农村公路应当按照相应的技术规范、操作规程和要求进行养护，保持路面整洁、路基和边坡稳定、桥隧安全、排水畅通及其附属设施完好，保证公路经常处于良好的技术状态。
-/

/- 养护要求。按规范养护，并同时维持条文列举的各项技术状态。 -/
def ruralRoadMaintenance (followsStandards cleanSurface stableBaseAndSlopes safeBridgesAndTunnels clearDrainage intactAccessories : Bool) : Bool :=
  followsStandards && cleanSurface && stableBaseAndSlopes && safeBridgesAndTunnels && clearDrainage && intactAccessories
theorem blockedDrainageFailsMaintenance (standards surface base bridges accessories : Bool) :
    ruralRoadMaintenance standards surface base bridges false accessories = false := by
  simp [ruralRoadMaintenance]
example : ruralRoadMaintenance true true true true true true = true := by decide
example : ruralRoadMaintenance true true true false true true = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市农村公路养护管理条例»
