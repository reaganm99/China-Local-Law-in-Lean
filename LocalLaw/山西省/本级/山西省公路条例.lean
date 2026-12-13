import Std

/- 《山西省公路条例》
山西省人民代表大会常务委员会 · 索引公布日 2012-11-29，施行日 2013-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
-/

namespace LocalLaw.«山西省».«本级».«山西省公路条例»

/- 原文
第三条　县级以上人民政府应当加强对公路工作的组织领导，将公路事业的发展纳入国民经济和社会发展规划，将公路（收费公路除外）的建设、养护和公路管理机构工作经费列入财政预算，并随着本级财政收入的增长逐步增加。
-/

/- 财政预算。县级以上政府将非收费公路建设和养护经费列入预算 -/
def roadBudgetRequired (countyOrAbove tollRoad : Bool) : Bool :=
  countyOrAbove && !tollRoad

theorem untolledRoadBudgetRequired (countyOrAbove tollRoad : Bool)
    (hLevel : countyOrAbove = true) (hUntolled : tollRoad = false) :
    roadBudgetRequired countyOrAbove tollRoad = true := by
  simp [roadBudgetRequired, hLevel, hUntolled]

example : roadBudgetRequired true false = true := by decide
example : roadBudgetRequired true true = false := by decide
example : roadBudgetRequired false false = false := by decide

/- 原文
第三十一条　专用公路用于社会公共运输的，经专用公路主管部门申请，省公路管理机构可以决定向该专用公路派驻公路管理人员，实施路政管理。
-/

/- 专用公路路政管理。专用公路用于社会公共运输时，经主管部门申请，省公路管理机构可派驻人员 -/
def mayAssignRoadManagers (publicTransport authorityApplied : Bool) : Bool :=
  publicTransport && authorityApplied

theorem noAssignmentWithoutApplication (publicTransport : Bool) :
    mayAssignRoadManagers publicTransport false = false := by
  simp [mayAssignRoadManagers]

example : mayAssignRoadManagers true true = true := by decide
example : mayAssignRoadManagers false true = false := by decide
example : mayAssignRoadManagers true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省公路条例»
