import Std

/- 《南京市老山景区保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2012-10-22，施行日 2013-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
-/

namespace LocalLaw.«江苏省».«南京市».«南京市老山景区保护条例»

/- 原文
第十七条　景区内的河床、溪流、沼泽、湖泊等，除按照景区规划的要求进行整治、利用外，应当保持原貌，不得截流、改向、填堵或者进行其他改变。
-/

/- 景区水体与相关地貌原貌保护。原貌应当保持，按景区规划要求进行整治、利用的情形除外。 -/
def scenicWaterPreservationCheck
    (changesOriginalCondition planCompliantRestorationOrUse : Bool) : Bool :=
  !changesOriginalCondition || planCompliantRestorationOrUse

theorem changeRequiresScenicPlanException (planCompliant : Bool) :
    scenicWaterPreservationCheck true planCompliant = planCompliant := by
  simp [scenicWaterPreservationCheck]

example : scenicWaterPreservationCheck true true = true := by decide
example : scenicWaterPreservationCheck true false = false := by decide
example : scenicWaterPreservationCheck false false = true := by decide

/- 原文
第三十二条　景区内观光游览的交通工具以生态承载能力为限，实行总量控制。
观光游览等经营服务的交通工具应当使用电力、天然气等清洁能源，按照规定配备安全、卫生设施，按照指定线路和站点行驶或者停靠。
-/

/- 观光游览交通工具总量与经营服务车辆要求。观光游览交通工具总量以生态承载能力为限，所涉经营服务车辆应满足清洁能源、规定设施和指定线路站点要求。 -/
def scenicTourVehicleCheck (vehicleCount capacityLimit : Nat)
    (cleanEnergy requiredSafetyAndSanitation designatedRouteAndStops : Bool) : Bool :=
  decide (vehicleCount ≤ capacityLimit) &&
    cleanEnergy && requiredSafetyAndSanitation && designatedRouteAndStops

theorem capacityExceededDespiteVehicleCompliance (vehicleCount capacityLimit : Nat)
    (h : ¬ vehicleCount ≤ capacityLimit) :
    scenicTourVehicleCheck vehicleCount capacityLimit true true true = false := by
  simp [scenicTourVehicleCheck, h]

example : scenicTourVehicleCheck 12 12 true true true = true := by decide
example : scenicTourVehicleCheck 13 12 true true true = false := by decide
example : scenicTourVehicleCheck 10 12 true false true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市老山景区保护条例»
