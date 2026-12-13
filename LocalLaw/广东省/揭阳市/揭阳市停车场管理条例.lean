import Std

/- 《揭阳市停车场管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市停车场管理条例»

/- 原文
第七条　市、县（市、区）人民政府自然资源主管部门应当会同城市管理和综合执法、住房城乡建设、公安机关等部门，依据国土空间规划、城市综合交通体系规划以及交通需求状况，组织编制停车场专项规划，报同级人民政府批准后公布实施。
停车场专项规划应当坚持建筑物配建停车场为主，路外公共停车场为辅，道路临时停车泊位为补充的原则，以需求为导向，统筹兼顾、节约资源、科学布局，并与其他专项规划相衔接。
经批准的停车场专项规划，不得擅自变更；确需变更的，应当充分听取社会公众的意见，报原批准机关审批，并向社会公布。
-/

/- 第三款。批准的专项规划确需变更时，须听取公众意见、报原批准机关审批并向社会公布。 -/
def approvedPlanChangeCompliant
    (necessary publicConsulted originalAuthorityApproved announced : Bool) : Bool :=
  necessary && publicConsulted && originalAuthorityApproved && announced

theorem originalAuthorityReviewRequired (announced : Bool) :
    approvedPlanChangeCompliant true true false announced = false := by
  cases announced <;> decide

example : approvedPlanChangeCompliant true true true true = true := by decide
example : approvedPlanChangeCompliant true false true true = false := by decide

/- 原文
第八条　市、县（市、区）人民政府城市管理和综合执法部门应当会同同级住房城乡建设、公安机关、交通运输等部门根据停车场专项规划，制定政府投资的公共停车场的年度建设计划，报同级人民政府批准后公布实施。
-/

/- 年度建设计划。政府投资公共停车场年度计划应由有关部门依专项规划共同制定，经同级政府批准后公布实施。 -/
def annualPlanCanBePublishedAndImplemented
    (jointlyPrepared basedOnSpecialPlan peerGovernmentApproved : Bool) : Bool :=
  jointlyPrepared && basedOnSpecialPlan && peerGovernmentApproved

theorem annualPlanRequiresApproval :
    annualPlanCanBePublishedAndImplemented true true false = false := by decide

example : annualPlanCanBePublishedAndImplemented true true true = true := by decide
example : annualPlanCanBePublishedAndImplemented true false true = false := by decide

/- 原文
第二十二条　居住区停车场应当首先满足本居住区的业主、物业使用人的停车需要，停车场不能满足需求时，经业主依法共同决定，可以在业主共有的道路以及其他空置场地施划停车泊位。
新增停车泊位不得占用绿化用地、消防通道、登高消防操作场地和按照规划配建的专用设施用地，不得阻碍交通、妨碍居民正常生活。
-/

/- 第一款增设停车泊位。居住区停车场需求未满足且业主依法共同决定时，可以在业主共有道路或其他空置场地施划泊位。 -/
def residentialSpacesEligible (shortage collectiveDecision sharedRoad otherVacantArea : Bool) : Bool :=
  shortage && collectiveDecision && (sharedRoad || otherVacantArea)

theorem satisfiedDemandBlocksAdditionalSpaces (decision road vacant : Bool) :
    residentialSpacesEligible false decision road vacant = false := by
  cases decision <;> cases road <;> cases vacant <;> decide

example : residentialSpacesEligible true true false true = true := by decide
example : residentialSpacesEligible true false true true = false := by decide

/- 原文
第二十五条　因紧急情况、举办重大活动或者重大节假日等原因，公共停车场不能满足停车需求时，鼓励公共建筑物配建的专用停车场在满足自身合理需求的情况下，向社会开放。
-/

/- 公共建筑专用停车场共享。在条文所列情形造成公共停车场供给不足，且公共建筑能满足自身合理需求时，鼓励其配建专用停车场向社会开放。 -/
def dedicatedParkingSharingEncouraged
    (listedCause publicParkingInsufficient ownReasonableNeedsMet : Bool) : Bool :=
  listedCause && publicParkingInsufficient && ownReasonableNeedsMet

theorem eventShortageSupportsSharing :
    dedicatedParkingSharingEncouraged true true true = true := by decide

example : dedicatedParkingSharingEncouraged true false true = false := by decide
example : dedicatedParkingSharingEncouraged true true false = false := by decide

/- 原文
第三十四条　下列车辆使用道路临时停车泊位的，应当免收停放服务费：
（一）停放时间不足三十分钟的车辆；
（二）消防车、救护车、市政工程抢修车辆、军警车辆；
（三）残疾人本人驾驶的专用车辆；
（四）根据有关法律、法规规定，应当免收停放服务费的其他车辆。
-/

/- 道路临时停车费用免收。不足三十分钟、所列特定车辆、残疾人本人驾驶专用车辆或其他法定免收情形均应免收。 -/
def streetParkingFeeWaived (minutes : Nat)
    (listedServiceVehicle disabledDrivingOwnSpecialVehicle otherExemption : Bool) : Bool :=
  decide (minutes < 30) || listedServiceVehicle || disabledDrivingOwnSpecialVehicle || otherExemption

theorem thirtyMinutesRequiresOtherExemption :
    streetParkingFeeWaived 30 false false false = false := by decide

example : streetParkingFeeWaived 29 false false false = true := by decide
example : streetParkingFeeWaived 45 false true false = true := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市停车场管理条例»
