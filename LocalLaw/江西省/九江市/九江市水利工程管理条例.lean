import Std

/- 《九江市水利工程管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2021-08-17，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
-/

namespace LocalLaw.«江西省».«九江市».«九江市水利工程管理条例»

/- 原文
第二十三条　在水利工程管理范围内，禁止任何单位和个人从事下列活动：
（一）在行洪、排涝的河道和渠道内设置影响行洪和输水的障碍物或者种植林木和高秆作物；
（二）损毁、破坏水利工程设施；
（三）在水库内筑坝拦汊或者填占水库；
（四）倾倒、堆放建筑垃圾、渣土等影响水利工程安全或者正常运行的废弃物；
（五）开渠、挖塘、打井、爆破、葬坟、采石、取土、开采地下资源；
（六）擅自移动、破坏水利工程标志；
（七）其他影响水利工程安全或者正常运行的行为。
在水利工程保护范围内，任何单位和个人不得从事影响水利工程运行和危害水利工程安全的爆破、打井、采石、取土等活动。
-/

/- 水利工程管理范围和保护范围内的非敏感行为。区分管理范围列举禁令与保护范围内作业的运行及安全条件。 -/
inductive WaterworksArea where
  | management | protection | elsewhere

inductive WaterworksActivity where
  | riverObstruction | riverTreeOrTallCropPlanting | facilityDamage
  | reservoirEmbankment | reservoirFilling | wasteDumping | canalOrPondDigging
  | wellDrilling | burial | quarrying | soilRemoval | undergroundExtraction
  | unauthorizedMarkerRelocation | markerDamage | other

def waterworksProhibited (area : WaterworksArea) (activity : WaterworksActivity)
    (floodOrDrainageChannel impedesFloodOrConveyance affectsOperation endangersWorks : Bool) : Bool :=
  match area with
  | .management =>
    match activity with
    | .riverObstruction => floodOrDrainageChannel && impedesFloodOrConveyance
    | .riverTreeOrTallCropPlanting => floodOrDrainageChannel
    | .wasteDumping | .other => affectsOperation || endangersWorks
    | _ => true
  | .protection =>
    match activity with
    | .wellDrilling | .quarrying | .soilRemoval | .other => affectsOperation && endangersWorks
    | _ => false
  | .elsewhere => false

theorem reservoirFillingProhibited (channel impedes operation danger : Bool) :
    waterworksProhibited .management .reservoirFilling channel impedes operation danger = true := rfl

example : waterworksProhibited .protection .wellDrilling false false true true = true := rfl
example : waterworksProhibited .management .wasteDumping false false false false = false := rfl

end LocalLaw.«江西省».«九江市».«九江市水利工程管理条例»
