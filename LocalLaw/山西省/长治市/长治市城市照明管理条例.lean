import Std

/- 《长治市城市照明管理条例》
长治市人民代表大会常务委员会 · 索引公布日 2021-04-13，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
-/

namespace LocalLaw.«山西省».«长治市».«长治市城市照明管理条例»

/- 原文
第十二条　下列区域应当设置景观照明设施：
（一）重点道路、城市快速路两侧高层建（构）筑物；
（二）主要景观河道、水库以及两岸建（构）筑物；
（三）城市广场、公园绿地、图书馆、体育场（馆）、博物馆、商业街（区）、机场、车站、码头、桥梁、高架桥、立交桥以及其他大型公共场所；
（四）城市地标性建（构）筑物、具有历史纪念意义的建（构）筑物（群）；
（五）其他需要设置景观照明设施的区域。
-/

/- 第一、二项列举情形。重点道路或城市快速路两侧的高层建构筑物以及主要景观河道、水库和两岸建构筑物应设置景观照明 -/
def requiresLandscapeLightingUnderFirstTwoItems
    (alongKeyRoad alongCityExpressway highRiseStructure mainScenicWatercourseOrReservoir
      structureOnBanksOfCoveredWaters : Bool) : Bool :=
  ((alongKeyRoad || alongCityExpressway) && highRiseStructure) ||
    mainScenicWatercourseOrReservoir || structureOnBanksOfCoveredWaters

theorem expresswayHighRiseRequiresLandscapeLighting (alongKeyRoad water bank : Bool) :
    requiresLandscapeLightingUnderFirstTwoItems alongKeyRoad true true water bank = true := by
  simp [requiresLandscapeLightingUnderFirstTwoItems]

example : requiresLandscapeLightingUnderFirstTwoItems false true false false false = false := by decide
example : requiresLandscapeLightingUnderFirstTwoItems false false false false true = true := by decide

/- 原文
第三十八条　城市照明设施、室外灯光广告应当符合有关环境照明技术规范的要求,不得影响周围居民的正常生活。
-/

/- 技术规范和居民生活。城市照明设施和室外灯光广告同时受技术规范与居民正常生活保护要求约束 -/
def breachesLightingRequirements
    (urbanLightingFacility outdoorIlluminatedAdvertisement meetsTechnicalStandards
      affectsNormalResidentialLife : Bool) : Bool :=
  (urbanLightingFacility || outdoorIlluminatedAdvertisement) &&
    (!meetsTechnicalStandards || affectsNormalResidentialLife)

theorem compliantTechnologyDoesNotExcuseDisturbance (facility advertisement : Bool) :
    breachesLightingRequirements facility advertisement true true =
      (facility || advertisement) := by
  simp [breachesLightingRequirements]

example : breachesLightingRequirements true false true true = true := by decide
example : breachesLightingRequirements false true true false = false := by decide
example : breachesLightingRequirements false true false false = true := by decide

end LocalLaw.«山西省».«长治市».«长治市城市照明管理条例»
