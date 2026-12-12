import Std

/- 《泰州市城市快速路管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市城市快速路管理条例»

/- 原文
第八条　城市快速路禁止行人以及下列车辆通行：
（一）非机动车；
（二）摩托车、残疾人专用车、拖拉机、低速载货汽车、三轮汽车；
（三）履带车、牵引车、专项作业车、轮式专用机械车、拖挂施工机具的车辆；
（四）悬挂试车号牌、教练车号牌的车辆；
（五）设计最高时速低于七十公里的车辆；
（六）法律、法规和交通标志禁止通行的其他车辆。
执行交通治安管理、抢险救援等任务的警车、消防车、抢险救援车不受前款规定限制。
-/

/- 城市快速路车辆通行限制。车辆属于第一款列举类别或设计最高时速不足七十公里即受限，执行相关任务的警车、消防车、抢险救援车适用第二款例外。列举类别合并为一个外部判定。 -/
def vehiclePassageProhibited (listedVehicle : Bool) (designSpeedKmh : Nat)
    (policeFireOrRescueVehicle assignedMission : Bool) : Bool :=
  (listedVehicle || decide (designSpeedKmh < 70)) && !(policeFireOrRescueVehicle && assignedMission)

theorem qualifyingMissionVehicleIsExempt (listedVehicle : Bool) (designSpeedKmh : Nat) :
    vehiclePassageProhibited listedVehicle designSpeedKmh true true = false := by
  simp [vehiclePassageProhibited]

example : vehiclePassageProhibited false 69 false false = true := by decide
example : vehiclePassageProhibited false 70 false false = false := by decide
example : vehiclePassageProhibited true 69 true false = true := by decide

/- 原文
第十条　进入城市快速路的车辆，遇雨、雾、路面结冰或者其他有碍正常行驶情况时，应当减速行驶并加大行车间距。
进入城市快速路的车辆，能见度低于二百米时，应当开启雾灯和防眩目近光灯、示廓灯、前后位灯，时速不得超过五十公里，与同一车道内前车保持安全行车间距；能见度低于五十米时，还应当开启危险报警闪光灯，以不超过二十公里的时速就近驶离城市快速路。
-/

/- 城市快速路低能见度限速与驶离。能见度低于五十米时适用二十公里时速上限及就近驶离要求；从五十米到低于二百米适用五十公里时速上限。 -/
def visibilitySpeedAndExit (visibilityMeters : Nat) : Option Nat × Bool :=
  if visibilityMeters < 50 then (some 20, true)
  else if visibilityMeters < 200 then (some 50, false)
  else (none, false)

theorem underFiftyRequiresLowerLimitAndExit {visibilityMeters : Nat}
    (low : visibilityMeters < 50) :
    visibilitySpeedAndExit visibilityMeters = (some 20, true) := by
  simp [visibilitySpeedAndExit, low]

example : visibilitySpeedAndExit 49 = (some 20, true) := by decide
example : visibilitySpeedAndExit 50 = (some 50, false) := by decide
example : visibilitySpeedAndExit 200 = (none, false) := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市城市快速路管理条例»
