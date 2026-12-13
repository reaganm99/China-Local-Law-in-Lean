import Std

/- 《上海市消防条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
-/

namespace LocalLaw.«上海市».«本级».«上海市消防条例»

/- 原文
第三十六条　居民聚居区、大型商业区、党政机关、学校、铁路干线、名胜古迹、风景游览区以及其他重要场所周边，在国家规定的距离范围内不得新建、改建、扩建易燃易爆危险物品的生产设施或者储存场所。已经建成的易燃易爆危险物品的生产设施或者储存场所周边，在国家规定的距离范围内不得建造居民聚居区、大型商业区。
-/

/- 行政选址。国家规定距离内禁止在重要场所周边增建所列危险设施或在既有危险设施周边建聚居和大型商业区。 -/
def hazardSitePlanningBar36 (withinNationalDistance importantSite newAlteredExpandedHazardFacility existingHazardFacility newResidentialOrLargeCommercial : Bool) : Bool := withinNationalDistance && ((importantSite && newAlteredExpandedHazardFacility) || (existingHazardFacility && newResidentialOrLargeCommercial))
theorem hazardSitePlanningBar36Positive : hazardSitePlanningBar36 true false false true true = true := rfl
example : hazardSitePlanningBar36 true false false true true = true := rfl
example : hazardSitePlanningBar36 false false false true true = false := rfl

/- 原文
第四十一条　人民防空工程、普通地下建筑物、地铁、地下通道等地下空间的产权人、物业管理单位或者使用人应当遵守国家和本市有关地下空间消防安全的管理规定。
-/

/- 全文。地下空间产权人、物业管理单位、使用人须遵守消防管理规则。 -/
def undergroundFireDuty41 (undergroundSpace owner propertyManager user compliesFireRules : Bool) : Bool := undergroundSpace && (owner || propertyManager || user) && compliesFireRules
theorem undergroundFireDuty41Positive : undergroundFireDuty41 true false true false true = true := rfl
example : undergroundFireDuty41 true false true false true = true := rfl
example : undergroundFireDuty41 false false true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市消防条例»
