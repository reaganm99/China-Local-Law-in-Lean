import Std

/- 《杭州市城市国际化促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-06-02
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市国际化促进条例»

/- 原文
第十三条　市和区、县（市）人民政府应当就以下事项制定政策措施，营造国际创新创业生态环境：
（一）完善政产学研合作机制；
（二）加强国际产业交流合作，建设创新创业平台；
（三）引进和培育国际化人才；
（四）引导资本服务于创新创业企业、投入技术研发；
（五）培育科技型初创企业，推动小微企业发展；
（六）促进知识产权保护与成果转化应用；
（七）其他事项。
-/

/- 第十三条第（一）至（六）项。以各项是否纳入政策措施为输入，核验明确列举事项的覆盖情况。 -/
def coversListedInnovationMeasures
    (cooperation internationalExchange entrepreneurshipPlatforms internationalTalent
      capitalForEnterprises capitalForResearch startupCultivation smallEnterpriseDevelopment
      intellectualProperty resultsApplication : Bool) : Bool :=
  cooperation && internationalExchange && entrepreneurshipPlatforms && internationalTalent &&
    capitalForEnterprises && capitalForResearch && startupCultivation &&
    smallEnterpriseDevelopment && intellectualProperty && resultsApplication

theorem startupOmissionFailsCoverage :
    coversListedInnovationMeasures true true true true true true false true true true = false := by
  decide

example : coversListedInnovationMeasures true true true true true true true true true true = true := by
  decide
example : coversListedInnovationMeasures true true true true true false true true true true = false := by
  decide

/- 原文
第二十七条　市和区、县（市）人民政府应当通过编制和实施城市设计，加强对城市景观风貌的规划设计和控制引导。
城市设计应当保护自然山水格局和历史文化遗存，体现地域特色、时代特征、人文精神和艺术品位。
城市核心区、重要沿山滨水区、历史风貌区等区域，可以划定为城市景观风貌重点管控区域。
-/

/- 第二十七条第二款。逐项核验城市设计保护自然山水格局、历史文化遗存并体现四项特征的要求。 -/
def meetsLandscapeDesignRequirements
    (naturalLandscape historicalRemains regionalCharacter contemporaryFeatures
      humanisticSpirit artisticQuality : Bool) : Bool :=
  naturalLandscape && historicalRemains && regionalCharacter && contemporaryFeatures &&
    humanisticSpirit && artisticQuality

theorem missingArtisticQualityFailsDesignCheck :
    meetsLandscapeDesignRequirements true true true true true false = false := by
  decide

example : meetsLandscapeDesignRequirements true true true true true true = true := by decide
example : meetsLandscapeDesignRequirements true false true true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市国际化促进条例»


/- 《杭州市城市国际化促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-06-02
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市国际化促进条例».Extra14

/- 原文
第十四条　规划建设创新园区、产业园区、国际合作园区等，建设国家自主创新示范区。
-/

/- 园区及创新示范区规划建设。规划建设条列园区并建设国家自主创新示范区 -/
def innovationParkPlanning (innovationPark industrialPark internationalCooperationPark nationalInnovationDemonstrationZone : Bool) : Bool :=
  (innovationPark || industrialPark || internationalCooperationPark) && nationalInnovationDemonstrationZone

theorem innovationParkPlanningBoundary :
    innovationParkPlanning true true true true = true ∧ innovationParkPlanning true true true false = false := by decide

example : innovationParkPlanning true true true true = true := by decide
example : innovationParkPlanning true true true false = false := by decide

/- 原文
第十七条　发展数字经济，建设具有全球影响力的“互联网+”创新创业中心，形成国际一流的云平台和大数据平台，构建国际前沿和高端产业集群，建设全球领先的信息经济科创中心，培育具有国际竞争力的创新型领军企业。
-/

/- 数字经济发展的政策内容。建设数字创新创业中心、国际云与数据平台，培育产业集群及创新领军企业 -/
def digitalEconomyInternationalization (digitalEconomy innovationCenter cloudAndDataPlatforms industryClusters innovativeLeadEnterprises : Bool) : Bool :=
  digitalEconomy && innovationCenter && cloudAndDataPlatforms && industryClusters && innovativeLeadEnterprises

theorem digitalEconomyInternationalizationBoundary :
    digitalEconomyInternationalization true true true true true = true ∧ digitalEconomyInternationalization true true true true false = false := by decide

example : digitalEconomyInternationalization true true true true true = true := by decide
example : digitalEconomyInternationalization true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市国际化促进条例».Extra14
