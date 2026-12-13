import Std

/- 《大同市御河流域生态保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
-/

namespace LocalLaw.«山西省».«大同市».«大同市御河流域生态保护条例»

/- 原文
第二十条　御河流域内实施河湖库岸线管理，对保护范围内水域和土地的利用应当符合河道行洪、输水和滩涂开发的规定。
在河道管理和保护范围建设拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，应当符合国家规定的防洪标准和其他有关的技术要求，工程建设方案应当依法报水行政主管部门审查同意。
禁止在引调水工程沿线保护范围从事采石、采砂、取土、爆破等活动。
-/

/- 第二款河道管理和保护范围内的所列工程。建设所列工程须满足防洪标准及其他技术要求，工程方案须依法报水行政主管部门审查同意 -/
def meetsRiverProjectRequirements (floodStandard technicalRequirements reviewApproved : Bool) : Bool :=
  floodStandard && technicalRequirements && reviewApproved

theorem standardsAloneDoNotSuffice :
    meetsRiverProjectRequirements true true false = false := rfl

example : meetsRiverProjectRequirements true true true = true := rfl
example : meetsRiverProjectRequirements false true true = false := rfl

/- 原文
第二十一条　县（区）人民政府对水土流失严重地区采取人工修复与自然恢复相结合的措施，提高植被覆盖率，减少水土流失。
-/

/- 县区政府对水土流失严重地区的修复措施。水土流失严重地区须采取人工修复与自然恢复相结合的措施 -/
def meetsRestorationRequirement (severe artificial natural : Bool) : Bool :=
  !severe || (artificial && natural)

theorem singleRestorationMeasureInsufficient (artificial natural : Bool)
    (oneMissing : artificial = false ∨ natural = false) :
    meetsRestorationRequirement true artificial natural = false := by
  rcases oneMissing with h | h
  · simp [meetsRestorationRequirement, h]
  · simp [meetsRestorationRequirement, h]

example : meetsRestorationRequirement true true false = false := rfl
example : meetsRestorationRequirement true true true = true := rfl

end LocalLaw.«山西省».«大同市».«大同市御河流域生态保护条例»
