import Std

/- 《天津市实施《中华人民共和国种子法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-09-29，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国种子法》办法»

/- 原文
第十二条　种质资源保护区或者种质资源保护地内禁止以下行为：
（一）采集或者采伐种质资源；
（二）狩猎、放牧、开垦、烧荒、采矿等；
（三）倾倒废弃物、排放污水和有毒有害物质；
（四）引进新的物种；
（五）其他危害种质资源的行为。
-/

/- 保护区保护地内禁止倾倒排放。种质资源保护区或保护地内禁止倾倒废物排放污水及有毒有害物质 -/
def seedResourceZonePollutionBan (resourceReserve protectedSite wasteDumping sewageDischarge toxicDischarge : Bool) : Bool :=
  (resourceReserve || protectedSite) && (wasteDumping || sewageDischarge || toxicDischarge)

theorem seedResourceZonePollutionBanBoundary :
    seedResourceZonePollutionBan true true true true true = true ∧ seedResourceZonePollutionBan false false true true true = false := by decide

example : seedResourceZonePollutionBan true true true true true = true := by decide
example : seedResourceZonePollutionBan false false true true true = false := by decide

/- 原文
第二十二条　经备案引种的品种被原审定省、自治区、直辖市撤销审定的，停止在本市推广、销售。
-/

/- 原审定撤销后的推广销售停止。备案引种品种原省级审定撤销的停止在天津推广销售 -/
def revokedSeedVarietySaleStopped (introducedByFiling revokedByOriginalProvince inTianjin promotion sale : Bool) : Bool :=
  introducedByFiling && revokedByOriginalProvince && inTianjin && (promotion || sale)

theorem revokedSeedVarietySaleStoppedBoundary :
    revokedSeedVarietySaleStopped true true true true true = true ∧ revokedSeedVarietySaleStopped true true false true true = false := by decide

example : revokedSeedVarietySaleStopped true true true true true = true := by decide
example : revokedSeedVarietySaleStopped true true false true true = false := by decide

/- 原文
第四十条　市和区人民政府采取措施，支持育种研究、种源农业基础建设、培育“育繁推一体化”企业，促进现代农作物种业发展。
-/

/- 市区政府种业支持职责。市政府及区政府采取措施支持育种科研、种业基础建设和一体化企业 -/
def publicSeedIndustrySupport (municipalGovernment districtGovernment breedingResearchSupport seedInfrastructure integratedSeedEnterpriseSupport : Bool) : Bool :=
  (municipalGovernment || districtGovernment) && (breedingResearchSupport || seedInfrastructure || integratedSeedEnterpriseSupport)

theorem publicSeedIndustrySupportBoundary :
    publicSeedIndustrySupport true true true true true = true ∧ publicSeedIndustrySupport false false true true true = false := by decide

example : publicSeedIndustrySupport true true true true true = true := by decide
example : publicSeedIndustrySupport false false true true true = false := by decide

/- 原文
第四十三条　扶持专业化良种繁育基地建设，鼓励种子企业建立稳定的种子生产基地。
-/

/- 良种基地和企业生产基地扶持。扶持专业良种繁育基地，鼓励种子企业建立稳定生产基地 -/
def seedBasePublicSupport (specializedImprovedSeedBase seedEnterprise stableProductionBase : Bool) : Bool :=
  specializedImprovedSeedBase || (seedEnterprise && stableProductionBase)

theorem seedBasePublicSupportBoundary :
    seedBasePublicSupport true true true = true ∧ seedBasePublicSupport false true false = false := by decide

example : seedBasePublicSupport true true true = true := by decide
example : seedBasePublicSupport false true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国种子法》办法»
