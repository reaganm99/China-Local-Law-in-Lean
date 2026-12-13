import Std

/- 《洛阳市道路交通安全条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2013-12-24
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市道路交通安全条例»

/- 原文
第六条　电视、广播、报刊、网络媒体等相关单位，有宣传道路交通安全法律法规和无偿发布道路交通安全管理、气象预警等公益信息的义务。
-/

/- 媒体道路交通安全公益义务。相关媒体单位须宣传道路交通安全法律法规，并无偿发布道路交通安全管理、气象预警等公益信息。 -/
def mediaDutiesMet (relevant publicizes publishesForFree : Bool) : Bool :=
  !relevant || (publicizes && publishesForFree)

theorem required_free_publication (publicizes : Bool) :
    mediaDutiesMet true publicizes false = false := by
  simp [mediaDutiesMet]

example : mediaDutiesMet true true true = true := by decide
example : mediaDutiesMet true false true = false := by decide

/- 原文
第二十条　客运机动车、出租车、校车、重型载货汽车、危险化学品运输车，应当按照国家有关规定安装、使用有卫星定位功能的行驶记录仪。
-/

/- 特定机动车行驶记录仪义务。客运机动车、出租车、校车、重型载货汽车及危险化学品运输车须按国家有关规定安装和使用具有卫星定位功能的行驶记录仪。 -/
inductive RecorderVehicle where
  | passengerTransport | taxi | schoolBus | heavyTruck | hazardousChemicalTransport | other

def recorderRequired : RecorderVehicle → Bool
  | .other => false
  | _ => true

def recorderDutiesMet (vehicle : RecorderVehicle)
    (satellitePositioning installedAsRequired usedAsRequired : Bool) : Bool :=
  !recorderRequired vehicle || (satellitePositioning && installedAsRequired && usedAsRequired)

theorem school_bus_requires_use :
    recorderDutiesMet .schoolBus true true false = false := by decide

example : recorderDutiesMet .taxi true true true = true := by decide
example : recorderDutiesMet .heavyTruck false true true = false := by decide
example : recorderDutiesMet .other false false false = true := by decide

/- 原文
第二十八条　吸食、注射毒品或者长期服用依赖性精神药品成瘾尚未戒除的，不得驾驶机动车。
-/

/- 成瘾尚未戒除人员的机动车驾驶禁止。将条列情形形成且尚未戒除的成瘾作为本条驾驶禁止的条件。 -/
def drivingBarred (drivingMotorVehicle listedAddiction overcome : Bool) : Bool :=
  drivingMotorVehicle && listedAddiction && !overcome

theorem ongoing_addiction_bars_driving :
    drivingBarred true true false = true := by decide

example : drivingBarred true true true = false := by decide
example : drivingBarred true false false = false := by decide
example : drivingBarred false true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市道路交通安全条例»
