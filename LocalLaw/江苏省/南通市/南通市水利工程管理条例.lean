import Std

/- 《南通市水利工程管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
-/

namespace LocalLaw.«江苏省».«南通市».«南通市水利工程管理条例»

/- 原文
第十八条　本市中心城区、县（市）城区范围内建设项目占用水域造成水域减少的，应当根据所占用水域的面积、容量及其对水域功能的不利影响，由建设单位或者个人就近兴建等效替代水域工程。等效替代水域工程经水行政主管部门验收合格后方可投入使用。
-/

/- 城区建设项目占用水域。城区建设占用水域并造成水域减少时须就近建等效替代工程，替代工程投用前应由水行政主管部门验收合格 -/
def nearbyEquivalentReplacementRequired (inUrbanArea occupiesWater reducesWater : Bool) : Bool :=
  inUrbanArea && occupiesWater && reducesWater

def article18UseConditionMet (replacementRequired acceptedByWaterAuthority : Bool) : Bool :=
  !replacementRequired || acceptedByWaterAuthority

theorem replacement_use_requires_acceptance (inUrbanArea occupiesWater reducesWater : Bool)
    (h : nearbyEquivalentReplacementRequired inUrbanArea occupiesWater reducesWater = true)
    (acceptedByWaterAuthority : Bool)
    (hUse : article18UseConditionMet
      (nearbyEquivalentReplacementRequired inUrbanArea occupiesWater reducesWater)
      acceptedByWaterAuthority = true) :
    acceptedByWaterAuthority = true := by
  simpa [article18UseConditionMet, h] using hUse

example : article18UseConditionMet
    (nearbyEquivalentReplacementRequired true true true) true = true := by decide
example : article18UseConditionMet
    (nearbyEquivalentReplacementRequired true true true) false = false := by decide

/- 原文
第二十五条　市、县（市、区）人民政府应当以水利工程为依托，根据其风景资源与环境条件，对可以开展观光、娱乐、休闲、度假或者科普、文化、教育等活动的区域，建设水利风景区，并加强管理。
-/

/- 水利风景区建设和管理。以水利工程为依托，按资源和环境条件判断区域能否开展所列活动之一 -/
def scenicAreaRequired (basedOnWaterWorks leisureSuitable educationalSuitable : Bool) : Bool :=
  basedOnWaterWorks && (leisureSuitable || educationalSuitable)

theorem recreation_or_education_qualifies (leisureSuitable educationalSuitable : Bool)
    (h : leisureSuitable = true ∨ educationalSuitable = true) :
    scenicAreaRequired true leisureSuitable educationalSuitable = true := by
  rcases h with h | h <;> simp [scenicAreaRequired, h]

example : scenicAreaRequired true false true = true := by decide
example : scenicAreaRequired true false false = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市水利工程管理条例»
