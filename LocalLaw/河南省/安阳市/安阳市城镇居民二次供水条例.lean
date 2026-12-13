import Std

/- 《安阳市城镇居民二次供水条例》
安阳市人民代表大会常务委员会 · 索引公布日 2019-01-03，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例»

/- 原文
第八条　新建、改建、扩建的居民住宅对水压要求超过城镇公共供水管网水压标准的，应当配套建设城镇居民二次供水设施。
城镇居民二次供水设施应当与建筑主体工程同时设计、同时施工、同时验收。
城镇公共供水企业应当参与城镇居民二次供水设施设计方案的技术审查。
-/

/- 配建设施的适用工程与同步环节。新建、改建、扩建住宅的水压需求超过管网水压标准时应当配建，设施应与主体同时设计、施工及验收，公共供水企业应参与设计方案技术审查。 -/
inductive HousingWork where
  | newBuild | alteration | extension
  deriving DecidableEq

def requiresSecondaryFacility (_work : HousingWork) (exceedsStandard : Bool) : Bool :=
  exceedsStandard

def secondaryFacilityRequirements (work : HousingWork)
    (exceedsStandard facilityBuilt designTogether constructionTogether acceptanceTogether
      utilityParticipated : Bool) : Bool :=
  (!requiresSecondaryFacility work exceedsStandard || facilityBuilt) &&
    (!facilityBuilt || (designTogether && constructionTogether && acceptanceTogether &&
      utilityParticipated))

theorem excess_demand_requires_facility (work : HousingWork)
    (design construction acceptance review : Bool) :
    secondaryFacilityRequirements work true false design construction acceptance review =
      false := by
  rfl

example : secondaryFacilityRequirements .extension true true true true true true = true := by decide
example : secondaryFacilityRequirements .alteration true true true true false true = false := by decide

/- 原文
第二十条　计量水表应当经法定计量检定机构检定合格，并按照国家规定的周期进行检定或者到期轮换。经检定不合格的，应当予以更换。
-/

/- 水表检定与不合格更换。水表应经法定机构检定合格，并按规定周期检定或到期轮换；检定不合格应予更换。 -/
inductive MeterVerification where
  | qualifiedByStatutoryBody | failed | other
  deriving DecidableEq

def meterRequirements (status : MeterVerification)
    (periodicVerification dueRotation replaced : Bool) : Bool :=
  match status with
  | .qualifiedByStatutoryBody => periodicVerification || dueRotation
  | .failed => replaced
  | .other => false

theorem failed_meter_requires_replacement (verified rotated : Bool) :
    meterRequirements .failed verified rotated false = false := by rfl

example : meterRequirements .qualifiedByStatutoryBody false true false = true := by decide
example : meterRequirements .qualifiedByStatutoryBody false false false = false := by decide
example : meterRequirements .failed false false true = true := by decide

end LocalLaw.«河南省».«安阳市».«安阳市城镇居民二次供水条例»
