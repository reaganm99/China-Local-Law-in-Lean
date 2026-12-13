import Std

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2023-08-07，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市海拉尔国家森林公园樟子松保护条例»

/- 原文
第十四条　樟子松古树保护措施与文物保护单位的保护措施相关时，由市人民政府林业和草原主管部门与文物保护主管部门协商，共同制定保护措施。
-/

/- 古树保护与文物保护衔接。两类保护措施相关时，由市林草主管部门与文物保护主管部门协商并共同制定 -/
def protectionCoordinationSatisfied
    (related consulted jointlyAdopted : Bool) : Bool :=
  !related || (consulted && jointlyAdopted)

theorem jointMeasuresSatisfyCoordination :
    protectionCoordinationSatisfied true true true = true := by decide

example : protectionCoordinationSatisfied false false false = true := by decide
example : protectionCoordinationSatisfied true true false = false := by decide
example : protectionCoordinationSatisfied true false true = false := by decide

/- 原文
第二十条　违反本条例规定，擅自移动或者毁坏樟子松古树保护设施和标志的，由市人民政府林业和草原主管部门处恢复费用三倍的罚款。
-/

/- 古树保护设施或标志的罚款。擅自移动或毁坏保护设施或标志的，罚款为恢复费用三倍，并保留第十九条规定的处罚优先适用规则 -/
def localFacilityFine (otherSpecificPenalty unauthorized moved damaged : Bool)
    (restorationCost : Nat) : Option Nat :=
  if !otherSpecificPenalty && unauthorized && (moved || damaged) then
    some (3 * restorationCost)
  else none

theorem unauthorizedDamageTriplesRestorationCost (cost : Nat) :
    localFacilityFine false true false true cost = some (3 * cost) := rfl

example : localFacilityFine false true true false 500 = some 1500 := by decide
example : localFacilityFine false false true false 500 = none := by decide
example : localFacilityFine true true false true 500 = none := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市海拉尔国家森林公园樟子松保护条例»
