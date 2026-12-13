import Std

/- 《绥化市机动车停车管理条例》
国家库镜像公布日 2023-11-15，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
依法取得居民住宅小区规划外停车位经营管理资格的人每年至少向业主大会、业主委员会报告一次。
-/

namespace LocalLaw.«黑龙江省».«绥化市».«停车经营报告»

/- 原文 · 第十六条（全文）
第十六条　居民住宅小区内，在不影响消防安全、道路通行的前提下，依照《中华人民共和国民法典》第二百七十八条规定，经业主大会同意后，可以在业主共有的道路或者其他场地上施划停车位，供业主有偿或者无偿使用。收取费用的，计费方式、收费标准、收益分配和管理等事项由业主大会决定。利用业主共有部分产生的停车服务收入，在扣除合理成本后，属于业主共有。
依法取得居民住宅小区规划外停车位经营管理资格的人应当以合理的方式向业主公开停车位经营、收益以及收益分配等情况，且每年不少于一次向业主大会、业主委员会报告，并及时答复业主提出的询问。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«黑龙江省».«绥化市».«停车经营报告»


/- 《绥化市机动车停车管理条例》
绥化市人民代表大会常务委员会 · 索引公布日 2023-11-15，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市机动车停车管理条例».Extra31

/- 原文
第三十一条　执行任务的军车、警车、消防车、救护车、救灾抢险车、环卫车、市政设施维护维修车、救助管理车以及持有肢体残疾证的人驾驶的专用机动车等车辆停放免收停车服务费。
-/

/- 停车服务费减免。所列公务、救助等车辆执行任务时免收停车服务费。持有肢体残疾证者驾驶专用机动车时也免收。其他获认定为条文所指等车辆的类别保留为外部事实。 -/
inductive ParkingVehicle where
  | military | police | fire | ambulance | disasterRelief | sanitation
  | municipalMaintenance | socialAssistance | disabilitySpecialMotor | other

def parkingFeeExempt (vehicle : ParkingVehicle) (onDuty driverHasPhysicalDisabilityCard
    otherVehicleCovered : Bool) : Bool :=
  match vehicle with
  | .military | .police | .fire | .ambulance | .disasterRelief | .sanitation
    | .municipalMaintenance | .socialAssistance => onDuty
  | .disabilitySpecialMotor => driverHasPhysicalDisabilityCard
  | .other => otherVehicleCovered

theorem certifiedDriverSpecialVehicleFree (onDuty otherCovered : Bool) :
    parkingFeeExempt .disabilitySpecialMotor onDuty true otherCovered = true := by rfl

example : parkingFeeExempt .sanitation true false false = true := by decide
example : parkingFeeExempt .sanitation false false false = false := by decide
example : parkingFeeExempt .disabilitySpecialMotor false false false = false := by decide

/- 原文
第三十二条　经营性公共停车场应当配建监控、门禁、车位占用状态提示、停车引导、电子信息数据处理以及接驳等信息化管理系统。
-/

/- 节选车位占用状态提示、停车引导、电子信息数据处理和接驳。经营性公共停车场应配建条文所列系统，本模型核对其中四类信息化系统。 -/
def parkingInformationRequirementsMet (commercialPublicLot occupancyDisplay
    parkingGuidance dataProcessing connection : Bool) : Prop :=
  commercialPublicLot = true →
    occupancyDisplay = true ∧ parkingGuidance = true ∧
      dataProcessing = true ∧ connection = true

theorem commercialLotNeedsGuidance (occupancyDisplay parkingGuidance dataProcessing connection : Bool)
    (h : parkingInformationRequirementsMet true occupancyDisplay parkingGuidance dataProcessing connection) :
    parkingGuidance = true :=
  (h rfl).2.1

example : parkingInformationRequirementsMet true true true true true := by
  unfold parkingInformationRequirementsMet
  decide
example : ¬ parkingInformationRequirementsMet true true false true true := by
  unfold parkingInformationRequirementsMet
  decide
example : parkingInformationRequirementsMet false false false false false := by
  unfold parkingInformationRequirementsMet
  decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市机动车停车管理条例».Extra31
