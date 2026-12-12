import Std

/- 《镇江市南朝陵墓石刻保护条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市南朝陵墓石刻保护条例»

/- 原文
第六条　市人民政府应当与南京市人民政府加强南朝陵墓石刻的协同保护，在考古发掘、学术研究、展示利用、资源整合以及跨区域执法协作等方面开展合作，强化保护规划、保护技术标准以及制度规范的衔接，推动南朝陵墓石刻历史文化内涵挖掘阐释、文旅融合创新发展、世界文化遗产联合申报等工作，提升南朝陵墓石刻的国际国内知名度和影响力。
-/

/- 镇江与南京协同保护。抽取两市开展协同保护时应衔接的三类标准和规范。 -/
def coordinatedStandards (plans technology norms : Bool) : Bool :=
  plans && technology && norms

theorem coordination_requires_plans (technology norms : Bool) :
    coordinatedStandards false technology norms = false := by
  rfl

example : coordinatedStandards true true true = true := by decide
example : coordinatedStandards true true false = false := by decide

/- 原文
第八条　本市南朝时期的陵墓石刻区域应当依法划定为地下文物埋藏区。经考古发现的南朝陵墓石刻相关不可移动文物，应当依法及时核定公布为文物保护单位或者登记公布为未定级不可移动文物。
-/

/- 考古发现后公布。经考古发现的相关不可移动文物，抽取核定公布与登记公布两条途径。 -/
def publicationSatisfied
    (archaeologicalRelic announcedProtected announcedUnclassified : Bool) : Bool :=
  archaeologicalRelic && (announcedProtected || announcedUnclassified)

theorem publication_routes (protectedSite unclassifiedSite : Bool) :
    publicationSatisfied true protectedSite unclassifiedSite = true ↔
      protectedSite = true ∨ unclassifiedSite = true := by
  cases protectedSite <;> cases unclassifiedSite <;> decide

example : publicationSatisfied true false true = true := by decide
example : publicationSatisfied true false false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市南朝陵墓石刻保护条例»
