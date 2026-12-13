import Std

/- 《龙岩市扬尘污染防治条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市扬尘污染防治条例»

/- 原文
第二十六条　可能发生污染天气时，市、县（市、区）人民政府应当发布大气污染预警等级，及时启动应急预案，并根据应急需要启动停止工地土石方作业和建（构）筑物爆破拆除施工等扬尘管理控制应急措施。
气象预报风速达到五级以上时，施工单位应当停止工地土石方作业和建（构）筑物爆破拆除施工。
-/

/- 污染天气预警与工地土石方作业。可能发生污染天气时，市、县政府发布预警等级并及时启动应急预案，按应急需要启动土石方停工措施。预报风速达到五级时，施工单位停止土石方作业。 -/
def requiresPollutionAlert (pollutionWeatherPossible : Bool) : Prop :=
  pollutionWeatherPossible = true
def requiresEmergencyPlan (pollutionWeatherPossible : Bool) : Prop :=
  pollutionWeatherPossible = true
def requiresEarthworkEmergencyMeasure
    (pollutionWeatherPossible emergencyNeedsEarthworkStop : Bool) : Bool :=
  pollutionWeatherPossible && emergencyNeedsEarthworkStop
def requiresEarthworkStop (forecastWindForce : Nat) : Bool :=
  decide (5 ≤ forecastWindForce)
theorem earthworkStopsAtForceFive : requiresEarthworkStop 5 = true := by decide
example : requiresEarthworkStop 6 = true := by decide
example : requiresEarthworkStop 4 = false := by decide
example : requiresEarthworkEmergencyMeasure true false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市扬尘污染防治条例»
