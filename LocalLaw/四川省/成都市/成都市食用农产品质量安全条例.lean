import Std

/- 《成都市食用农产品质量安全条例》
成都市人民代表大会常务委员会 · 施行日 2007-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
-/

namespace LocalLaw.«四川省».«成都市».«成都市食用农产品质量安全条例»

/- 原文
第三条　本条例所称食用农产品，是指经种植、养殖、采摘、捕捞等农业生产活动形成的，供人类食用的动植物、微生物及其产品。
-/

/- 第三条食用农产品定义。农业生产形成且供人类食用的动植物、微生物及其产品属于本条例定义 -/
def edibleFarmProduct (agriculturalOrigin qualifyingProduct humanConsumption : Bool) : Bool :=
  humanConsumption && agriculturalOrigin && qualifyingProduct

theorem edibleFarmProduct_requiresHumanConsumption (origin category : Bool) :
    edibleFarmProduct origin category false = false := by rfl

example : edibleFarmProduct true true true = true := by decide
example : edibleFarmProduct true true false = false := by decide

/- 原文
第八条　禁止向食用农产品生产场所排放重金属、硝酸盐、油类、酸液、碱液、剧毒废液、放射性废水或未经处理的含病原体的污水、废气，或者倾倒、填埋含有有毒有害物质超过国家标准规定的固体废弃物。
-/

/- 第八条向生产场所排放及倾倒、填埋的禁止范围。禁止向食用农产品生产场所排放条文列明的污染物，或倾倒、填埋有毒有害物质含量超出国家标准的固体废弃物 -/
def productionSiteProhibition
    (foodProductionSite listedDischarge dumpingOrLandfill exceedsNationalStandard : Bool) : Bool :=
  foodProductionSite && (listedDischarge || (dumpingOrLandfill && exceedsNationalStandard))

theorem productionSiteProhibition_ofListedDischarge (disposal overLimit : Bool) :
    productionSiteProhibition true true disposal overLimit = true := by rfl

example : productionSiteProhibition true false true true = true := by decide
example : productionSiteProhibition true false true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市食用农产品质量安全条例»
