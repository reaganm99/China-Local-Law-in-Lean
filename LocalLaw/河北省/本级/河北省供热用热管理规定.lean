import Std

/- 《河北省供热用热管理规定》
河北省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-09-28
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
-/

namespace LocalLaw.«河北省».«本级».«河北省供热用热管理规定»

/- 原文
第十九条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户可以在供热期开始三十日前向供热企业申请整个供热期暂停供热或者恢复用热，供热企业应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。具体办法由设区的市制定。
-/

/- 用户申请整个供热期暂停或恢复用热的列明条件。设施可分户关闭、其他用户用热和共用设施安全运行均不受影响，且在供热期开始三十日前申请。 -/
def meetsHeatingApplicationConditions
    (independentShutoff otherUsersUnaffected sharedFacilitiesSafe wholeSeason : Bool)
    (daysBeforeSeason : Nat) : Bool :=
  independentShutoff && otherUsersUnaffected && sharedFacilitiesSafe &&
    wholeSeason && decide (30 ≤ daysBeforeSeason)

theorem lateApplicationFailsDespiteFacilityConditions (days : Nat) (h : days < 30) :
    meetsHeatingApplicationConditions true true true true days = false := by
  simp [meetsHeatingApplicationConditions, Nat.not_le.mpr h]

example : meetsHeatingApplicationConditions true true true true 31 = true := by decide
example : meetsHeatingApplicationConditions true true false true 31 = false := by decide

/- 原文
第二十四条　供热企业对其运营管理的供热设备设施承担检查、维修、保养和更新改造责任，供热期开始十五日前完成年度检修、保养和更新改造，供热期间加强巡查巡检，及时消除隐患，保证供热设备设施安全稳定运行。热用户应当予以配合，有关部门和单位应当予以支持。
-/

/- 供热企业运营管理的供热设备设施，年度工作完成期限。年度检修、保养和更新改造均应在供热期开始十五日前完成。 -/
def meetsAnnualWorkDeadlines
    (overhaulDaysBefore maintenanceDaysBefore renewalDaysBefore : Nat) : Bool :=
  decide (15 ≤ overhaulDaysBefore) && decide (15 ≤ maintenanceDaysBefore) &&
    decide (15 ≤ renewalDaysBefore)

theorem lateRenewalFailsDespiteTimelyMaintenance (overhaul maintenance renewal : Nat)
    (h : renewal < 15) :
    meetsAnnualWorkDeadlines overhaul maintenance renewal = false := by
  simp [meetsAnnualWorkDeadlines, Nat.not_le.mpr h]

example : meetsAnnualWorkDeadlines 16 17 18 = true := by decide
example : meetsAnnualWorkDeadlines 14 17 18 = false := by decide

end LocalLaw.«河北省».«本级».«河北省供热用热管理规定»
