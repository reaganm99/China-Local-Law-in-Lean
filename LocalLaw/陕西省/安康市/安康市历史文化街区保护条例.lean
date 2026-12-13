import Std

/- 《安康市历史文化街区保护条例》
安康市人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
-/

namespace LocalLaw.«陕西省».«安康市».«安康市历史文化街区保护条例»

/- 原文
第三条　历史文化街区保护，遵循政府主导、公众参与、科学规划、严格保护、发展传承、合理利用的原则，保护历史文化遗产的真实性、完整性和可持续性，保持居民生活的延续性。
-/

/- 保护原则和保护目标。核查六项保护原则、遗产真实性完整性可持续性及居民生活延续性 -/
def heritageProtectionPrinciplesCheck (governmentLed publicParticipation scientificPlanning strictProtection developmentAndTransmission reasonableUse authentic intact sustainable residentContinuity : Bool) : Bool :=
  governmentLed && publicParticipation && scientificPlanning && strictProtection && developmentAndTransmission && reasonableUse && authentic && intact && sustainable && residentContinuity

theorem heritageProtectionPrinciples : heritageProtectionPrinciplesCheck true true true true true true true true true true = true ∧
    heritageProtectionPrinciplesCheck true true true true true true true true true false = false := by decide

example : heritageProtectionPrinciplesCheck true true true true true true true true true true = true := by decide
example : heritageProtectionPrinciplesCheck true true true true true true true true true false = false := by decide

/- 原文
第十八条　在历史文化街区核心保护范围内进行建设活动，应当符合保护规划以及下列规定：
（一）除必要的基础设施、公共服务设施和人居改善项目外，不得进行新建、扩建活动；
（二）对现有建筑进行整修的，应当保持或者恢复其历史文化风貌；
（三）对现有道路进行改建的，应当保持传统格局和空间环境；
（四）不得修建生产、储存含有易爆、易燃、放射、有毒害、腐蚀性物品的工厂、仓库；
（五）法律、法规规定的其他要求。
-/

/- 第一至三项的核心保护范围内建设约束。符合保护规划，新建扩建须属必要的列举项目，整修建筑须保持或恢复风貌，道路改建须保持格局和空间环境 -/
def heritageConstruction
    (planConforms newOrExpanded necessaryException repairsBuilding retainsAppearance restoresAppearance
      modifiesRoad retainsLayout retainsSpace : Bool) : Bool :=
  planConforms &&
    (!newOrExpanded || necessaryException) &&
    (!repairsBuilding || retainsAppearance || restoresAppearance) &&
    (!modifiesRoad || (retainsLayout && retainsSpace))

theorem heritageCoreConstruction :
    heritageConstruction true false false false false false true true false = false := by decide

example : heritageConstruction true false false true false true true true true = true := by decide
example : heritageConstruction true true false false false false false true true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市历史文化街区保护条例»
