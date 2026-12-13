import Std

/-
《北京市出租汽车管理条例》 · 1997年10月16日通过，2001年5月18日第一次修订，2002年3月29日第二次修订
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
-/

namespace LocalLaw.«北京市».«出租汽车管理»

/- 原文
第十八条　出租汽车乘客对出租汽车经营者及其从业人员在营运中侵犯其合法权益的行为，有权向出租汽车经营者反映或者向交通行政主管部门投诉。

乘客反映服务质量问题或者投诉应当自权利被侵犯之日起30天内提出，投诉时应当提供书面材料和出租汽车专用收费凭证、车辆牌号等证据。
-/

-- 仅判断针对营运中侵害合法权益行为的投诉时限和举证要求。
@[reducible]
def taxiComplaintMeetsRequirements (daysSinceInfringement : Nat)
    (writtenMaterials requiredEvidence : Bool) : Prop :=
  daysSinceInfringement ≤ 30 ∧ writtenMaterials = true ∧ requiredEvidence = true

theorem lateTaxiComplaintFails (days : Nat) (materials evidence : Bool)
    (late : 30 < days) : ¬ taxiComplaintMeetsRequirements days materials evidence := by
  intro eligible
  exact (Nat.not_le_of_lt late) eligible.1

example : taxiComplaintMeetsRequirements 30 true true := by decide
example : ¬ taxiComplaintMeetsRequirements 31 true true := by decide
example : ¬ taxiComplaintMeetsRequirements 30 true false := by decide

/- 原文
第十九条　交通行政主管部门受理乘客投诉后，应当及时调查处理，并在30天内将处理结果答复投诉人。
-/

-- 仅判断已受理投诉的答复时限，参数为受理至答复的天数。
@[reducible]
def taxiComplaintResponseInTime (daysAfterAcceptance : Nat) : Prop :=
  daysAfterAcceptance ≤ 30

theorem responseOnDayThirtyMeetsDeadline : taxiComplaintResponseInTime 30 := by decide

example : taxiComplaintResponseInTime 29 := by decide
example : ¬ taxiComplaintResponseInTime 31 := by decide

end LocalLaw.«北京市».«出租汽车管理»


/- 《北京市出租汽车管理条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286d53a22bb4
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
-/

namespace LocalLaw.«北京市».«本级».«北京市出租汽车管理条例».Extra21

/- 原文
第二十一条　机场、火车站、宾馆、饭店、医院等客运业务较集中的公共场所，其主管部门可根据出租汽车发展规划设立出租汽车营业站，公示站区范围，选派调度员，对出租汽车的营运进行调度和管理。
-/

/- 客运集中公共场所的出租汽车站权限。主管部门得依发展规划设立营业站，并公示站区设置调度 -/
def taxiRankAdministrativeAuthorization (competentVenueAuthority publicVenueWithConcentratedPassengerDemand consistentWithTaxiDevelopmentPlan stationBoundariesPublished : Bool) : Bool :=
  competentVenueAuthority && publicVenueWithConcentratedPassengerDemand && consistentWithTaxiDevelopmentPlan && stationBoundariesPublished

theorem taxiRankAdministrativeAuthorizationBoundary :
    taxiRankAdministrativeAuthorization true true true true = true ∧ taxiRankAdministrativeAuthorization true true true false = false := by decide

example : taxiRankAdministrativeAuthorization true true true true = true := by decide
example : taxiRankAdministrativeAuthorization true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市出租汽车管理条例».Extra21
