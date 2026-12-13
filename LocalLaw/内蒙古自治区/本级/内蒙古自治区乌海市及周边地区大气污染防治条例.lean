import Std

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区乌海市及周边地区大气污染防治条例»

/- 原文
第十七条　矿山企业进行爆破、土石方剥离、装卸车等作业时，应当采取洒水、喷淋等抑尘措施。
-/

/- 矿山土石方剥离和装卸车作业。矿山企业进行所列作业时应采取抑尘措施，洒水、喷淋是例示。 -/
def dustControlRequired (mineEnterprise stripping loading : Bool) : Bool :=
  mineEnterprise && (stripping || loading)

def dustControlMet (watering spraying otherDustControl : Bool) : Bool :=
  watering || spraying || otherDustControl

theorem mineDustControlAlternatives (watering spraying otherDustControl : Bool) :
    dustControlMet watering spraying otherDustControl = true ↔
      watering = true ∨ spraying = true ∨ otherDustControl = true := by
  simp [dustControlMet, Bool.or_eq_true, or_assoc]

example : dustControlRequired true false true && dustControlMet false true false = true := by decide
example : dustControlRequired true true false && dustControlMet false false false = false := by decide

/- 原文
第二十八条　自治区人民政府生态环境主管部门应当根据乌海市及周边地区空气质量状况和污染特征，牵头组织编制区域性生态保护红线、环境质量底线、资源利用上线、生态环境准入清单和大气污染联防联控联治规划，统筹考虑区域环境承载力、排污总量、社会经济发展现状、城市间或者开发区对城市相互影响等因素，科学确定区域环境质量改善目标、明确协同控制目标，优化区域经济布局，促进区域大气环境质量改善。
-/

/- 区域性规划编制时列举的统筹因素。条文列举区域环境承载力、排污总量、社会经济发展现状及城市间或者开发区对城市相互影响。 -/
def listedRegionalFactors
    (capacity emissions development cityEffects developmentZoneEffects : Bool) : Bool :=
  capacity && emissions && development && (cityEffects || developmentZoneEffects)

theorem regionalFactorsIncludeCrossBoundaryEffects
    (capacity emissions development cityEffects developmentZoneEffects : Bool)
    (checked : listedRegionalFactors capacity emissions development cityEffects developmentZoneEffects = true) :
    cityEffects = true ∨ developmentZoneEffects = true := by
  simp [listedRegionalFactors, Bool.and_eq_true, Bool.or_eq_true] at checked
  exact checked.2

example : listedRegionalFactors true true true false true = true := by decide
example : listedRegionalFactors true false true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区乌海市及周边地区大气污染防治条例»
