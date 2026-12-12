import Std

/- 《淮安市市容管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市市容管理条例»

/- 原文
第二十九条　市、县（区）人民政府应当合理规划布局农贸市场，按照标准化市场设置与管理规范要求，配套建设相关设施，引导经营者进入市场从事经营活动。
农贸市场开办者应当合理划分区域，保持设施完好、车辆停放有序、环境卫生整洁。
-/

/- 农贸市场开办者的管理要求。应合理划分区域，保持设施完好、车辆停放有序和环境卫生整洁 -/
def marketOperatorConditionsMet (reasonableZoning intactFacilities orderlyParking
    cleanEnvironment : Bool) : Bool :=
  reasonableZoning && intactFacilities && orderlyParking && cleanEnvironment

theorem marketConditionsRequireIntactFacilities (zoning parking clean : Bool) :
    marketOperatorConditionsMet zoning false parking clean = false := by
  simp [marketOperatorConditionsMet]

example : marketOperatorConditionsMet true true true true = true := by decide
example : marketOperatorConditionsMet true true false true = false := by decide

/- 原文
第三十六条　清运垃圾应当采用密闭方式，按照规定的时间和线路将生活垃圾运送至转运站，做到日产日清。
-/

/- 生活垃圾清运。应采用密闭方式，按规定时间和线路运至转运站，并做到日产日清 -/
def wasteCollectionConditionsMet (sealed onSchedule prescribedRoute
    reachedTransferStation clearedDaily : Bool) : Bool :=
  sealed && onSchedule && prescribedRoute && reachedTransferStation && clearedDaily

theorem collectionRequiresPrescribedRoute (sealed schedule station daily : Bool) :
    wasteCollectionConditionsMet sealed schedule false station daily = false := by
  simp [wasteCollectionConditionsMet]

example : wasteCollectionConditionsMet true true true true true = true := by decide
example : wasteCollectionConditionsMet true true true true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市市容管理条例»
