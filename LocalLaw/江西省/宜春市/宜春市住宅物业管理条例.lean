import Std

/- 《宜春市住宅物业管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2026-04-07，施行日 2026-04-07
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例»

/- 原文
第十六条　住宅区内按照规划建设的地上停车库以及不属于人民防空工程的地下停车位，开发建设单位依法取得专有部分权属登记后，方能出售、出租，并应当优先满足本住宅区业主需求。
-/

/- 开发建设单位出售或者出租住宅区内按规划建设的地上停车库。出售、出租前须依法取得专有部分权属登记，并须优先满足本住宅区业主需求。 -/
def compliesWithGroundGarageSaleOrLeaseRequirements
    (registered ownerDemandPrioritized : Bool) : Bool :=
  registered && ownerDemandPrioritized

theorem registrationDoesNotSatisfyOwnerPriority (registered : Bool) :
    compliesWithGroundGarageSaleOrLeaseRequirements registered false = false := by
  simp [compliesWithGroundGarageSaleOrLeaseRequirements]

example : compliesWithGroundGarageSaleOrLeaseRequirements true true = true := rfl
example : compliesWithGroundGarageSaleOrLeaseRequirements false true = false := rfl

/- 原文
第五十条　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主一致同意。
-/

/- 业主将住宅改变为经营性用房。除遵守法律、法规及管理规约外，还须经有利害关系的业主一致同意。 -/
def satisfiesResidentialConversionRequirements
    (compliesWithLaw compliesWithCovenant unanimousAffectedOwnerConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithCovenant && unanimousAffectedOwnerConsent

theorem missingUnanimityPrecludesCompliance (compliesWithLaw compliesWithCovenant : Bool) :
    satisfiesResidentialConversionRequirements compliesWithLaw compliesWithCovenant false = false := by
  simp [satisfiesResidentialConversionRequirements]

example : satisfiesResidentialConversionRequirements true true true = true := rfl
example : satisfiesResidentialConversionRequirements true false true = false := rfl

end LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例»
