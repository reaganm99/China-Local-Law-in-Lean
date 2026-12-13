import Std

/- 《太原市农业资源综合管理条例》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612812e0585369
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
-/

namespace LocalLaw.«山西省».«太原市».«太原市农业资源综合管理条例»

/- 原文
第二条　凡在本市行政区域内从事与农业资源开发、利用、保护和管理以及相关活动的单位和个人，必须遵守本条例。
本条例所称农业资源，是指与种植业、林业、畜牧业、渔业生产相关的土地、水、气候、生物等自然资源。
-/

/- 行政区域与活动范围。本市行政区域内从事农业资源开发、利用、保护、管理或相关活动的单位及个人适用本条例 -/
inductive ResourceActivity where
  | development | use | protection | management | related | other

def coveredActivity (inCity : Bool) (activity : ResourceActivity) : Bool :=
  inCity && match activity with
  | .development | .use | .protection | .management | .related => true
  | .other => false

theorem outsideCityNotCovered (activity : ResourceActivity) :
    coveredActivity false activity = false := by
  rfl

example : coveredActivity true .related = true := by decide
example : coveredActivity true .other = false := by decide
example : coveredActivity false .protection = false := by decide

/- 原文
第三条　农业资源综合管理与保护，坚持因地适宜、统筹规划，开发与保护并重的原则。在城市规划区内，农业资源开发利用规划应符合城市总体规划要求。
-/

/- 城市规划区内农业资源开发利用规划。在城市规划区内，农业资源开发利用规划应符合城市总体规划 -/
def meetsUrbanPlanClause (inUrbanPlanningArea resourceDevelopmentUsePlan conforms : Bool) :
    Bool :=
  !(inUrbanPlanningArea && resourceDevelopmentUsePlan) || conforms

theorem urbanResourcePlanRequiresConformity (conforms : Bool) :
    meetsUrbanPlanClause true true conforms = conforms := by
  cases conforms <;> decide

example : meetsUrbanPlanClause true true true = true := by decide
example : meetsUrbanPlanClause true true false = false := by decide
example : meetsUrbanPlanClause false true false = true := by decide

end LocalLaw.«山西省».«太原市».«太原市农业资源综合管理条例»
