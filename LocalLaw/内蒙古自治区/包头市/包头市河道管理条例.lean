import Std

/- 《包头市河道管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-08-05，施行日 2024-08-05
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市河道管理条例»

/- 原文
第五条　河道管理、整治和堤防维护的经费，按照分级负责的原则，由市和旗县区人民政府根据实际需要列入同级年度财政预算。
-/

/- 河道经费的本级预算列支。市及旗县区政府依据实际需要，将河道管理、整治和堤防维护经费列入同级年度财政预算 -/
inductive BudgetLevel where
  | city | countyDistrict | other

inductive RiverExpense where
  | management | rehabilitation | leveeMaintenance | other

def budgetAtSameLevel (level : BudgetLevel) (expense : RiverExpense) (actualNeed : Bool) : Bool :=
  match level, expense with
  | .other, _ => false
  | _, .other => false
  | _, _ => actualNeed

theorem countyLeveeMaintenanceBudget :
    budgetAtSameLevel .countyDistrict .leveeMaintenance true = true := by decide

example : budgetAtSameLevel .city .rehabilitation true = true := by decide
example : budgetAtSameLevel .city .rehabilitation false = false := by decide

/- 原文
第十五条　河道按照下列规定设立管理范围：
（一）有堤防的河道，为两岸堤防之间的水域、滩地、行洪区、堤防、防洪通道及护堤地（哈德门沟、昆都仑河、四道沙河、二道沙河、东河、五当沟、水涧沟、美岱沟等黄河一级支流护堤地为堤防两侧外坡堤脚向外30米，其他河道护堤地为堤防两侧外坡堤脚向外20米）；
（二）无堤防的河道，根据历史最高洪水位或者规划设计洪水位确定。
河道有堤防的河段按照下列规定设立保护范围：
（一）黄河一级支流河道管理范围外30米；
（二）其他河道管理范围外20米。
-/

/- 有堤防河段的护堤地与保护范围。护堤地从两侧外坡堤脚起算，保护范围从河道管理范围边界起算，黄河一级支流均为30米，其他河道均为20米 -/
def leveedRiverWidths (hasLevee primaryYellowRiverTributary : Bool) : Option (Nat × Nat) :=
  if hasLevee then
    let width := if primaryYellowRiverTributary then 30 else 20
    some (width, width)
  else none

theorem leveedPrimaryTributaryWidths :
    leveedRiverWidths true true = some (30, 30) := by decide

example : leveedRiverWidths true false = some (20, 20) := by decide
example : leveedRiverWidths false true = none := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市河道管理条例»
