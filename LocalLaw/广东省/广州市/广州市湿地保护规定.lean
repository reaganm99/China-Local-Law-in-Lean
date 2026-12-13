import Std

/- 《广州市湿地保护规定》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
-/

namespace LocalLaw.«广东省».«广州市».«广州市湿地保护规定»

/- 原文
第十九条　一般湿地通过采取管理和技术措施，保持其自然特性和生态特征，保护湿地内的水体、地形地貌、野生动植物资源等，维护湿地的生态功能。
-/

/- 一般湿地保护。以管理技术措施维护一般湿地的自然生态特征、水体地貌、野生动植物及生态功能。 -/
def generalWetlandProtection (managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions : Bool) : Bool :=
  managementAndTechnicalMeasures && maintainsNaturalFeatures && maintainsEcologicalCharacteristics && protectsWater && protectsLandforms && protectsWildlifeAndPlants && maintainsEcologicalFunctions

theorem generalWetlandProtectionIff (managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions : Bool) :
    generalWetlandProtection managementAndTechnicalMeasures maintainsNaturalFeatures maintainsEcologicalCharacteristics protectsWater protectsLandforms protectsWildlifeAndPlants maintainsEcologicalFunctions = true ↔ managementAndTechnicalMeasures = true ∧ maintainsNaturalFeatures = true ∧ maintainsEcologicalCharacteristics = true ∧ protectsWater = true ∧ protectsLandforms = true ∧ protectsWildlifeAndPlants = true ∧ maintainsEcologicalFunctions = true := by
  simp [generalWetlandProtection, Bool.and_eq_true, and_assoc]

example : generalWetlandProtection true true true true true true true = true := by decide
example : generalWetlandProtection false true true true true true true = false := by decide
example : generalWetlandProtection true false true true true true true = false := by decide
example : generalWetlandProtection true true false true true true true = false := by decide
example : generalWetlandProtection true true true false true true true = false := by decide
example : generalWetlandProtection true true true true false true true = false := by decide
example : generalWetlandProtection true true true true true false true = false := by decide
example : generalWetlandProtection true true true true true true false = false := by decide

/- 原文
第二十九条　在湿地保护范围内禁止从事下列活动：
（一）破坏鱼类等水生生物洄游通道，采用电鱼、炸鱼、毒鱼等灭绝性方式捕捞鱼类以及其他水生生物；
（二）破坏野生动植物的重要繁殖区、栖息地和原生地；
（三）排放污水或者有毒有害物质，投放可能危害水体、水生以及野生生物的化学物品或者倾倒固体废弃物；
（四）毁坏湿地保护、监测设施；
（五）其他破坏湿地资源的行为。
-/

/- 湿地禁限活动。湿地保护范围内禁止破坏迁徙通道、灭绝性捕捞等破坏生境、排放倾倒和毁坏设施等行为。 -/
inductive WetlandActivity where
  | migrationRouteDamage | destructiveFishing | breedingOrHabitatDamage
  | dischargeOrDumping | harmfulChemicalIntroduction | protectionOrMonitoringFacilityDamage
  | otherWetlandResourceDamage | unrelated
  deriving DecidableEq
def wetlandActivityBanned (withinWetlandProtection : Bool) (activity : WetlandActivity) : Bool :=
  withinWetlandProtection && (activity != .unrelated)
theorem wetlandProtectionFacilityDamageIff (withinWetlandProtection : Bool) :
    wetlandActivityBanned withinWetlandProtection .protectionOrMonitoringFacilityDamage = true ↔
    withinWetlandProtection = true := by
  cases withinWetlandProtection <;> decide
example : wetlandActivityBanned true .destructiveFishing = true := by decide
example : wetlandActivityBanned false .destructiveFishing = false := by decide

end LocalLaw.«广东省».«广州市».«广州市湿地保护规定»
