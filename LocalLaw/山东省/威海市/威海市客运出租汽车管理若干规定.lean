import Std

/- 《威海市客运出租汽车管理若干规定》
威海市人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-07-28
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
-/

namespace LocalLaw.«山东省».«威海市».«威海市客运出租汽车管理若干规定»

/- 原文
第二条　本规定所称客运出租汽车包括巡游出租汽车和网络预约出租汽车。
-/

/- 客运出租汽车分类。巡游出租汽车与网络预约出租汽车均为客运出租汽车。 -/
def isPassengerTaxiRule (cruising booked : Bool) : Bool :=
  cruising || booked

theorem isPassengerTaxi (cruising booked : Bool) : isPassengerTaxiRule cruising booked = (cruising || booked) := rfl

example : isPassengerTaxiRule false true = true := by decide
example : isPassengerTaxiRule false false = false := by decide

/- 原文
第五条　客运出租汽车应当安装、使用具有行驶记录功能的车辆卫星定位装置、应急报警装置、监控设备等车载运营设施设备。
巡游出租汽车还应当安装、使用计程计价设备、车载顶灯等车载运营设施设备。
-/

/- 巡游出租汽车附加设备义务。巡游出租汽车还应当安装、使用计程计价设备和车载顶灯。 -/
def meetsCruisingTaxiEquipmentDutyRule (cruising usesMeter usesRoofLight : Bool) : Bool :=
  !cruising || (usesMeter && usesRoofLight)

theorem meetsCruisingTaxiEquipmentDuty (cruising usesMeter usesRoofLight : Bool) : meetsCruisingTaxiEquipmentDutyRule cruising usesMeter usesRoofLight = (!cruising || (usesMeter && usesRoofLight)) := rfl

example : meetsCruisingTaxiEquipmentDutyRule true true true = true := by decide
example : meetsCruisingTaxiEquipmentDutyRule true false true = false := by decide

/- 原文
第八条　客运出租汽车驾驶员发现乘客遗失物应当妥善保管，及时联系失主领取，或者送交公安机关等有关部门处理。
-/

/- 遗失物保管及处理。驾驶员应妥善保管，并及时联系失主领取或者送交有关部门。 -/
def handlesTaxiLostPropertyRule (kept timelyContact delivered : Bool) : Bool :=
  kept && (timelyContact || delivered)

theorem handlesTaxiLostProperty (kept timelyContact delivered : Bool) : handlesTaxiLostPropertyRule kept timelyContact delivered = (kept && (timelyContact || delivered)) := rfl

example : handlesTaxiLostPropertyRule true false true = true := by decide
example : handlesTaxiLostPropertyRule true false false = false := by decide

end LocalLaw.«山东省».«威海市».«威海市客运出租汽车管理若干规定»
