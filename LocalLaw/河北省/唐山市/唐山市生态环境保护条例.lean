import Std

/- 《唐山市生态环境保护条例》
唐山市人民代表大会常务委员会 · 索引公布日 2022-11-30，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市生态环境保护条例»

/- 原文
第十二条　落实生态保护红线制度，在生态保护红线区域内实施严格的保护措施，禁止建设污染环境、破坏生态的项目。
-/

/- 生态保护红线内的建设禁令。在生态保护红线区域内禁止建设污染环境或破坏生态的项目 -/
def redlineConstructionProhibited (insideRedline pollutes damagesEcology : Bool) : Bool :=
  insideRedline && (pollutes || damagesEcology)

theorem redlineEitherHarmProhibits (pollutes damagesEcology : Bool)
    (harm : pollutes = true ∨ damagesEcology = true) :
    redlineConstructionProhibited true pollutes damagesEcology = true := by
  rcases harm with h | h
  · simp [redlineConstructionProhibited, h]
  · simp [redlineConstructionProhibited, h]

example : redlineConstructionProhibited true false true = true := by decide
example : redlineConstructionProhibited true false false = false := by decide
example : redlineConstructionProhibited false true true = false := by decide

/- 原文
第五十三条　市、县级人民政府应当在本条例实施后六个月内制定生态环境保护责任清单，依法明确各部门的生态环境保护监督管理职责，予以公示。
-/

/- 责任清单制定与公示。市、县级人民政府在施行后六个月内制定责任清单，依法明确各部门监管职责并予公示 -/
def responsibilityListComplies (monthsToAdoption : Nat)
    (lawfulAllocation publiclyPosted : Bool) : Bool :=
  decide (monthsToAdoption ≤ 6) && lawfulAllocation && publiclyPosted

theorem listRequiresPublication (monthsToAdoption : Nat) (lawfulAllocation : Bool) :
    responsibilityListComplies monthsToAdoption lawfulAllocation false = false := by
  simp [responsibilityListComplies]

example : responsibilityListComplies 6 true true = true := by decide
example : responsibilityListComplies 7 true true = false := by decide
example : responsibilityListComplies 5 true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市生态环境保护条例»
