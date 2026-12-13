import Std

/- 《酒泉市电动车管理条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市电动车管理条例»

/- 原文
第三条　本条例所称电动车，包括电动自行车、电动普通摩托车（电动普通两轮摩托车和电动普通三轮摩托车）、电动轻便摩托车（电动轻便两轮摩托车和电动轻便三轮摩托车）、电动三轮汽车、电动四轮低速汽车。
-/

/- 电动车定义。本条列举七种细分类别。 -/
inductive CoveredvehicleKind where
  | bicycle | ordinaryTwoWheel | ordinaryThreeWheel
  | mopedTwoWheel | mopedThreeWheel | threeWheelCar | lowSpeedFourWheelCar | other

def coveredVehicleRule : CoveredvehicleKind → Bool
  | .bicycle | .ordinaryTwoWheel | .ordinaryThreeWheel | .mopedTwoWheel | .mopedThreeWheel | .threeWheelCar | .lowSpeedFourWheelCar => true
  | _ => false

theorem coveredVehicle : coveredVehicleRule .mopedThreeWheel = true := by decide

example : coveredVehicleRule .lowSpeedFourWheelCar = true := by decide
example : coveredVehicleRule .other = false := by decide

/- 原文
第二十七条　电动车行经人行横道时应当减速慢行，遇行人正在通过人行横道的，应当停车让行。
电动车行经没有交通信号的道路时，遇行人横过道路，应当避让。
-/

/- 人行横道停车让行。行经人行横道须减速，行人正在通过时还须停车让行。 -/
def stopForCrossingPedestrianRule (crossing pedestrian slows stopsAndYields : Bool) : Bool :=
  (!crossing || slows) && (!(crossing && pedestrian) || stopsAndYields)

theorem stopForCrossingPedestrian : stopForCrossingPedestrianRule true true true false = false := by decide

example : stopForCrossingPedestrianRule true true true true = true := by decide
example : stopForCrossingPedestrianRule true false false false = false := by decide

/- 原文
第三十二条　饮酒、服用国家管制的精神药品或者麻醉药品不得驾驶电动车。
-/

/- 饮酒后禁止驾驶。饮酒后不得驾驶电动车。 -/
def drivingAfterDrinkingProhibitedRule (drove drankAlcohol : Bool) : Bool :=
  drove && drankAlcohol

theorem drivingAfterDrinkingProhibited : drivingAfterDrinkingProhibitedRule true true = true := by decide

example : drivingAfterDrinkingProhibitedRule true true = true := by decide
example : drivingAfterDrinkingProhibitedRule false true = false := by decide

/- 原文
第三十六条　电动车充电时应当确保安全，任何单位和个人不得违反用电安全规定私拉电线、插座为电动车充电。
禁止电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放、充电。
-/

/- 共用部位禁停禁充。电动车不得在住宅楼或公共建筑的公共门厅等所列共用部位停放或充电。 -/
def parkingInCommonAreaProhibitedRule (listedCommonArea parked charging : Bool) : Bool :=
  listedCommonArea && (parked || charging)

theorem parkingInCommonAreaProhibited : parkingInCommonAreaProhibitedRule true true false = true := by decide

example : parkingInCommonAreaProhibitedRule true false true = true := by decide
example : parkingInCommonAreaProhibitedRule false true true = false := by decide

/- 原文
第四十二条　公安机关交通管理部门及其交通警察应当依据事实和法律、法规的有关规定，对道路交通安全违法行为予以处罚。对于情节轻微，未影响道路通行的，指出违法行为，给予口头警告后放行。
-/

/- 轻微违法口头警告。道路交通安全违法情节轻微且未影响道路通行时，指出违法行为、口头警告后放行。 -/
def obstructionPrecludesWarningReleaseRule (violation minor affectedPassage : Bool) : Bool :=
  violation && minor && !affectedPassage

theorem obstructionPrecludesWarningRelease : obstructionPrecludesWarningReleaseRule true true true = false := by decide

example : obstructionPrecludesWarningReleaseRule true true false = true := by decide
example : obstructionPrecludesWarningReleaseRule true false false = false := by decide

/- 原文
第四十八条　本条例所称电动车中，电动自行车属于非机动车；电动普通摩托车、电动轻便摩托车、电动三轮汽车、电动四轮低速汽车属于机动车。
-/

/- 电动车的机动车分类。电动自行车属于非机动车，其余本条例所称电动车属于机动车。 -/
def article48MotorVehicle : CoveredvehicleKind → Bool
  | .ordinaryTwoWheel | .ordinaryThreeWheel
  | .mopedTwoWheel | .mopedThreeWheel
  | .threeWheelCar | .lowSpeedFourWheelCar => true
  | .bicycle | .other => false

theorem ordinaryTricycleIsMotorVehicle : article48MotorVehicle .ordinaryThreeWheel = true := by decide

example : article48MotorVehicle .threeWheelCar = true := by decide
example : article48MotorVehicle .bicycle = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市电动车管理条例»
