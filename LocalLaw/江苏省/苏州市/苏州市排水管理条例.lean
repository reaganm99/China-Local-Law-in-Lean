import Std

/- 《苏州市排水管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2014-02-05
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市排水管理条例»

/- 原文
第十七条　在汛期或者发生特殊情况时，排水单位和个人应当服从防汛指挥机构和排水行政主管部门的统一调度，按照要求排水。
-/

/- 统一调度排水。排水单位或个人在汛期或特殊情况时应服从统一调度并按要求排水 -/
def coordinatedDrainageDuty (drainageUnitOrPerson floodPeriod exceptionalSituation : Bool) : Bool :=
  drainageUnitOrPerson && (floodPeriod || exceptionalSituation)

theorem floodPeriodTriggersCoordinatedDrainage (exceptionalSituation : Bool) :
    coordinatedDrainageDuty true true exceptionalSituation = true := rfl

example : coordinatedDrainageDuty true false true = true := by decide
example : coordinatedDrainageDuty true false false = false := by decide
example : coordinatedDrainageDuty false true true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市排水管理条例»
