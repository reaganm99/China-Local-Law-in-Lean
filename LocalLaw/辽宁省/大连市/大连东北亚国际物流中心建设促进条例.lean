import Std

/- 《大连东北亚国际物流中心建设促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-11-21，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
-/

namespace LocalLaw.«辽宁省».«大连市».«大连东北亚国际物流中心建设促进条例»

/- 原文
第十二条　鼓励物流企业拓展海空航线数量，增加近洋和支线航运网络密度，开辟远洋干线，织密班列线路等陆运网络，增加运输频次，完善物流网络体系。
-/

/- 物流企业及物流网络。鼓励物流企业拓展海空航线、加密近洋与支线航运网络、开辟远洋干线、织密班列等陆运网络、增加运输频次及完善物流网络。 -/
inductive Article12Actor where
  | logisticsEnterprise
  | other
  deriving DecidableEq

inductive Article12Measure where
  | expandSeaOrAirRoutes
  | densifyShortSeaAndFeederNetwork
  | openOceanTrunkRoutes
  | densifyRailAndOtherLandNetwork
  | increaseTransportFrequency
  | improveLogisticsNetwork
  | other
  deriving DecidableEq

def article12Encouraged : Article12Actor → Article12Measure → Bool
  | .logisticsEnterprise, .expandSeaOrAirRoutes
  | .logisticsEnterprise, .densifyShortSeaAndFeederNetwork
  | .logisticsEnterprise, .openOceanTrunkRoutes
  | .logisticsEnterprise, .densifyRailAndOtherLandNetwork
  | .logisticsEnterprise, .increaseTransportFrequency
  | .logisticsEnterprise, .improveLogisticsNetwork => true
  | _, _ => false

theorem oceanTrunkRoutesEncouragedForLogisticsEnterprises :
    article12Encouraged .logisticsEnterprise .openOceanTrunkRoutes = true := rfl

example : article12Encouraged .logisticsEnterprise .increaseTransportFrequency = true := rfl
example : article12Encouraged .other .increaseTransportFrequency = false := rfl

/- 原文
第十五条　本市推进人工智能、物联网、大数据、云计算和区块链等技术在物流业的集成应用，鼓励物流企业加强物流核心技术和专业设备研发，依托现代信息技术发展标准化、专业化、自动化、智能化物流装备，推动智慧物流建设。
-/

/- 本市物流业及物流企业。市推进技术在物流业的集成应用并推动智慧物流建设，鼓励企业加强核心技术和专业设备研发及依托现代信息技术发展物流装备。 -/
inductive Article15Measure where
  | integrateTechnologyInLogistics
  | researchCoreTechnology
  | researchSpecializedEquipment
  | developModernInformationTechnologyBasedEquipment
  | buildSmartLogistics
  | other
  deriving DecidableEq

inductive Article15PolicyAction where
  | municipalPromotion
  | enterpriseEncouragement
  deriving DecidableEq

def article15PolicyAction : Article15Measure → Option Article15PolicyAction
  | .integrateTechnologyInLogistics | .buildSmartLogistics => some .municipalPromotion
  | .researchCoreTechnology
  | .researchSpecializedEquipment
  | .developModernInformationTechnologyBasedEquipment => some .enterpriseEncouragement
  | .other => none

theorem integrationAndResearchHaveDistinctPolicyActions :
    article15PolicyAction .integrateTechnologyInLogistics = some .municipalPromotion ∧
    article15PolicyAction .researchCoreTechnology = some .enterpriseEncouragement :=
  ⟨rfl, rfl⟩

example : article15PolicyAction .researchSpecializedEquipment = some .enterpriseEncouragement := rfl
example : article15PolicyAction .other = none := rfl

end LocalLaw.«辽宁省».«大连市».«大连东北亚国际物流中心建设促进条例»
