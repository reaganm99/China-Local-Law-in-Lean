import Std

/- 《长治市电动车管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2021-12-07，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
-/

namespace LocalLaw.«山西省».«长治市».«长治市电动车管理条例»

/- 原文
第十五条　电动车销售者、维修者、废旧电动车回收者应当提供电动车废旧铅蓄电池更换、回收服务，建立台账，并将收集的废旧铅蓄电池交由生产企业回收利用或者交由具有危险废物经营资质的单位统一处理。
-/

/- 电动车废旧铅蓄电池处理。列明主体须提供更换、回收服务并建台账，收集后交生产企业回收利用或交有危险废物经营资质的单位统一处理 -/
def batteryDutyMet (replacementService collectionService ledger producerRecycles qualifiedUnitTreats : Bool) : Bool :=
  replacementService && collectionService && ledger && (producerRecycles || qualifiedUnitTreats)

theorem producer_route_still_requires_both_services (replacementService collectionService : Bool) :
    batteryDutyMet replacementService collectionService true true false =
      (replacementService && collectionService) := by
  cases replacementService <;> cases collectionService <;> decide

example : batteryDutyMet true true true false true = true := by decide
example : batteryDutyMet true false true true false = false := by decide
example : batteryDutyMet true true true false false = false := by decide

/- 原文
第三十五条　电动车充电时应当确保安全，任何单位和个人不得违反用电安全要求私拉电线和插座为电动车充电。
禁止电动车在住宅楼、公共建筑的公共门厅、共用走道、楼梯间、楼道等共用部位，以及疏散通道、安全出口、消防车通道及其两侧影响通行的区域、人员密集场所的室内区域停放、充电。
-/

/- 列明场所的电动车停放与充电。疏散通道和安全出口禁止停放或充电，消防车通道两侧仅纳入影响通行的区域 -/
inductive ListedLocation where
  | sharedBuildingArea | evacuationPassage | exit | fireLane
  | fireLaneSide (obstructsPassage : Bool) | crowdedIndoorArea

def parkingOrChargingProhibited : ListedLocation → Bool
  | .fireLaneSide obstructsPassage => obstructsPassage
  | _ => true

theorem fire_lane_side_depends_on_obstruction (obstructsPassage : Bool) :
    parkingOrChargingProhibited (.fireLaneSide obstructsPassage) = obstructsPassage := rfl

example : parkingOrChargingProhibited .evacuationPassage = true := by decide
example : parkingOrChargingProhibited (.fireLaneSide true) = true := by decide
example : parkingOrChargingProhibited (.fireLaneSide false) = false := by decide

end LocalLaw.«山西省».«长治市».«长治市电动车管理条例»
