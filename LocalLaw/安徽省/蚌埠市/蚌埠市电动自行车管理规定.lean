import Std

/-!
《蚌埠市电动自行车管理规定》 · 2023年8月31日通过，2023年9月22日安徽省人大常委会批准，2023年10月9日公布
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7

第14条　集中充电综合服务费应明码标价，设施用电依场所执行规定电价，物业服务企业或者其他管理人不得额外加价收取电费。

模型适用于电动自行车集中充电设施。电价执行情况及是否额外加价由外部核定。
模型覆盖明码标价、电价及加价禁令，第三款规定鼓励措施。
-/

namespace LocalLaw.«安徽省».«蚌埠市».«电动自行车管理»

/- 原文 · 第十四条（全文）
第十四条　电动自行车集中充电设施经营者收取充电综合服务费应当明码标价。
住宅小区内电动自行车集中充电设施用电，执行居民生活合表电价并实行峰谷分时电价；住宅小区以外电动自行车集中充电设施用电，按其所在场所执行相应分类电价。物业服务企业或者其他管理人不得额外向电动自行车集中充电设施经营者加价收取电费。
鼓励电动自行车集中充电设施经营者降低充电服务费，或者在充电综合服务费不变的情况下延长充电时间，引导居民使用集中充电设施。鼓励物业服务企业或者其他管理人不向电动自行车集中充电设施经营者收取管理费用或者少收管理费用。
-/
def meetsMandatoryChargingRequirements (inResidentialCommunity chargesServiceFee priceDisclosed
    residentialTariff timeOfUseTariff siteTariff managerAddsElectricityMarkup : Bool) : Prop :=
  (chargesServiceFee = true → priceDisclosed = true) ∧
    (if inResidentialCommunity then residentialTariff = true ∧ timeOfUseTariff = true
     else siteTariff = true) ∧
    managerAddsElectricityMarkup = false

theorem manager_electricity_markup_precludes_compliance (inResidentialCommunity chargesServiceFee
    priceDisclosed residentialTariff timeOfUseTariff siteTariff : Bool) :
    ¬ meetsMandatoryChargingRequirements inResidentialCommunity chargesServiceFee priceDisclosed
      residentialTariff timeOfUseTariff siteTariff true := by
  intro meets
  cases meets.2.2

example : meetsMandatoryChargingRequirements true true true true true false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements true true true true false false false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : meetsMandatoryChargingRequirements false false false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true false false false true false := by
  unfold meetsMandatoryChargingRequirements
  decide

example : ¬ meetsMandatoryChargingRequirements false true true false false true true := by
  unfold meetsMandatoryChargingRequirements
  decide

end LocalLaw.«安徽省».«蚌埠市».«电动自行车管理»


/- 《蚌埠市电动自行车管理规定》
蚌埠市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市电动自行车管理规定».Extra9

/- 原文
第九条　驾驶电动自行车上道路行驶，不得有下列妨碍安全驾驶的行为：
（一）醉酒驾驶、服用国家管制的精神药品或者麻醉药品后驾驶；
（二）逆向行驶、追逐竞驶；
（三）牵引动物、浏览电子设备、以手持方式拨打接听电话等；
（四）牵引、助推车辆；
（五）双手离把或者手中持物；
（六）驶入高速公路、城市快速路等禁止非机动车通行的区域；
（七）法律、法规规定的其他妨碍安全驾驶的行为。
-/

/- 电动自行车道路驾驶禁止行为。驾驶电动自行车上道路时，逐项禁止所列妨碍安全驾驶行为，保留第三项同类行为及其他依法禁止的妨碍安全驾驶行为 -/
inductive DrivingConduct where
  | drunkDriving | drivingAfterControlledPsychotropic | drivingAfterControlledNarcotic
  | wrongWay | racing | towingAnimal | browsingDevice | handheldCall | similarDistraction
  | towingVehicle | pushingVehicle | bothHandsOff | holdingObject
  | enteringNonMotorVehicleRestrictedArea | otherStatutorySafetyInterference | other
  deriving DecidableEq

def prohibitedWhenRidingOnRoad (onRoadOnElectricBicycle : Bool)
    (conduct : DrivingConduct) : Bool :=
  match conduct with
  | .other => false
  | _ => onRoadOnElectricBicycle

theorem enteringRestrictedAreaIsProhibited (onRoadOnElectricBicycle : Bool) :
    prohibitedWhenRidingOnRoad onRoadOnElectricBicycle .enteringNonMotorVehicleRestrictedArea =
      onRoadOnElectricBicycle := rfl

example : prohibitedWhenRidingOnRoad true .handheldCall = true := by decide
example : prohibitedWhenRidingOnRoad false .racing = false := by decide
example : prohibitedWhenRidingOnRoad true .other = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市电动自行车管理规定».Extra9
