import Std

/- 《西安市湿地保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-07-05，施行日 2024-07-05
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
-/

namespace LocalLaw.«陕西省».«西安市».«西安市湿地保护条例»

/- 原文
第一条　为了加强湿地的保护与管理，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》《陕西省湿地保护条例》和有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的加强湿地保护与管理。将立法目的中的加强湿地保护与管理表示为布尔判定。 -/
def advancesWetlandPurpose (strengthensProtection : Bool) (strengthensManagement : Bool) : Bool := strengthensProtection || strengthensManagement

theorem advancesWetlandPurpose_of_condition (strengthensProtection : Bool) (strengthensManagement : Bool) (h : strengthensManagement = true) : advancesWetlandPurpose strengthensProtection strengthensManagement = true := by
  simp [advancesWetlandPurpose, h]

example : advancesWetlandPurpose false true = true := by decide
example : advancesWetlandPurpose false false = false := by decide

/- 原文
第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
本条例所称湿地资源，是指湿地及依附湿地栖息、繁衍、生存的野生生物资源。
-/

/- 湿地定义中排除水田及养殖用人工水域和滩涂。将湿地定义中排除水田及养殖用人工水域和滩涂表示为布尔判定。 -/
def qualifiesAsWetland (significantEcologicalFunction : Bool) (standingWater : Bool) (paddy : Bool) (artificialAquaculture : Bool) : Bool := significantEcologicalFunction && standingWater && !paddy && !artificialAquaculture

theorem qualifiesAsWetland_requires_significantEcologicalFunction (significantEcologicalFunction : Bool) (standingWater : Bool) (paddy : Bool) (artificialAquaculture : Bool) (h : qualifiesAsWetland significantEcologicalFunction standingWater paddy artificialAquaculture = true) : significantEcologicalFunction = true := by
  simp only [qualifiesAsWetland, Bool.and_eq_true] at h
  grind

example : qualifiesAsWetland true true false false = true := by decide
example : qualifiesAsWetland true true true false = false := by decide

/- 原文
第十八条　湿地保护规划确定的禁止开发建设区域内，除水资源保护利用、防洪工程建设维护管理及防洪抢险外，不得从事与湿地保护无关的开发建设活动。
湿地保护规划确定的限制开发建设区域内的开发建设活动，应当以保护湿地和生物多样性为主，不得从事其他开发建设活动。
-/

/- 禁建区域内与湿地保护无关开发建设的禁令及例外。将禁建区域内与湿地保护无关开发建设的禁令及例外表示为布尔判定。 -/
def prohibitsUnrelatedDevelopment (prohibitedZone : Bool) (unrelated : Bool) (waterResources : Bool) (floodWorks : Bool) (emergencyFloodResponse : Bool) : Bool := prohibitedZone && unrelated && !(waterResources || floodWorks || emergencyFloodResponse)

theorem prohibitsUnrelatedDevelopment_requires_prohibitedZone (prohibitedZone : Bool) (unrelated : Bool) (waterResources : Bool) (floodWorks : Bool) (emergencyFloodResponse : Bool) (h : prohibitsUnrelatedDevelopment prohibitedZone unrelated waterResources floodWorks emergencyFloodResponse = true) : prohibitedZone = true := by
  simp only [prohibitsUnrelatedDevelopment, Bool.and_eq_true] at h
  grind

example : prohibitsUnrelatedDevelopment true true false false false = true := by decide
example : prohibitsUnrelatedDevelopment true true false false true = false := by decide

/- 原文
第二十六条　湿地公园建设应当严格按照湿地公园规划进行，维护湿地区域生物多样性及湿地生态系统结构与功能的完整性，与湿地自然景观相协调，不得破坏、污染湿地。
在河道、水库及其他水工程管理范围内建设湿地公园的，应当征得水行政主管部门同意，其工程设施应当符合水资源保护、水源地保护、防洪及排污口设置要求和标准，不得危害堤防安全，影响行洪畅通和水源安全。
-/

/- 在水工程管理范围内建设湿地公园须征得水行政主管部门同意。将在水工程管理范围内建设湿地公园须征得水行政主管部门同意表示为布尔判定。 -/
def needsWaterAuthorityConsent (buildsWetlandPark : Bool) (inWaterWorksManagementArea : Bool) : Bool := buildsWetlandPark && inWaterWorksManagementArea

theorem needsWaterAuthorityConsent_requires_buildsWetlandPark (buildsWetlandPark : Bool) (inWaterWorksManagementArea : Bool) (h : needsWaterAuthorityConsent buildsWetlandPark inWaterWorksManagementArea = true) : buildsWetlandPark = true := by
  simp only [needsWaterAuthorityConsent, Bool.and_eq_true] at h
  grind

example : needsWaterAuthorityConsent true true = true := by decide
example : needsWaterAuthorityConsent true false = false := by decide

/- 原文
第三十一条　恢复或者建设湿地，应当符合湿地保护的相关标准和技术规范，建设生态保护带、隔离带，加强水土保持。防洪、抗旱、水系治理等涉及湿地的工程应当兼顾湿地生态功能，最大限度地减少对野生生物生息繁衍场所的影响和损害。
恢复或者建设湿地，应当种植适宜本地环境生长的湿地植物，根据野生动物活动特点和规律，建设野生动物繁殖、栖息环境。
-/

/- 恢复或建设湿地须符合保护标准及技术规范。将恢复或建设湿地须符合保护标准及技术规范表示为布尔判定。 -/
def requiresWetlandStandards (restoration : Bool) (construction : Bool) : Bool := restoration || construction

theorem requiresWetlandStandards_of_condition (restoration : Bool) (construction : Bool) (h : construction = true) : requiresWetlandStandards restoration construction = true := by
  simp [requiresWetlandStandards, h]

example : requiresWetlandStandards false true = true := by decide
example : requiresWetlandStandards false false = false := by decide

/- 原文
第三十六条　湿地利用应当符合湿地保护规划，与湿地资源的承载能力和环境容量相适应，科学、节约、可持续地利用湿地资源，不得破坏野生生物的生存环境、改变湿地生态系统的基本功能、超出资源的再生能力或者给野生生物物种造成永久性损害。
-/

/- 湿地利用须符合湿地保护规划并与承载能力和环境容量相适应。将湿地利用须符合湿地保护规划并与承载能力和环境容量相适应表示为布尔判定。 -/
def meetsWetlandUsePlanningCriteria (matchesPlan : Bool) (withinResourceCapacity : Bool) (withinEnvironmentCapacity : Bool) : Bool := matchesPlan && withinResourceCapacity && withinEnvironmentCapacity

theorem meetsWetlandUsePlanningCriteria_requires_matchesPlan (matchesPlan : Bool) (withinResourceCapacity : Bool) (withinEnvironmentCapacity : Bool) (h : meetsWetlandUsePlanningCriteria matchesPlan withinResourceCapacity withinEnvironmentCapacity = true) : matchesPlan = true := by
  simp only [meetsWetlandUsePlanningCriteria, Bool.and_eq_true] at h
  grind

example : meetsWetlandUsePlanningCriteria true true true = true := by decide
example : meetsWetlandUsePlanningCriteria true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市湿地保护条例»
