import Std

/- 《阜新市细河保护条例》
阜新市人民代表大会常务委员会 · 索引公布日 2024-08-28，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市细河保护条例»

/- 原文
第十三条　市、细河流域县自然资源主管部门应当依据国土空间规划，对细河流域国土空间实行分区、分类用途管制。
细河流域国土空间开发利用活动应当符合国土空间管制要求，并依法取得规划许可。
禁止在细河干流和支流岸线管控范围内新建、扩建化工园区和化工项目。
禁止在细河干流和重要支流岸线管控范围内新建、改建、扩建尾矿库，以提升安全水平、生态环境保护水平为目的的改建除外。
-/

/- 第二款国土空间开发利用。细河流域国土空间开发利用活动须同时符合国土空间管制要求并依法取得规划许可 -/
def spatialDevelopmentComplies (inBasin meetsControls hasLawfulPermit : Bool) : Prop :=
  inBasin = true → meetsControls = true ∧ hasLawfulPermit = true

theorem permitStillRequiresSpatialCompliance {meetsControls : Bool} :
    spatialDevelopmentComplies true meetsControls true ↔ meetsControls = true := by
  constructor
  · intro h
    exact (h rfl).1
  · intro h _
    exact ⟨h, rfl⟩

example : spatialDevelopmentComplies true true true := by
  unfold spatialDevelopmentComplies
  decide

example : ¬ spatialDevelopmentComplies true false true := by
  unfold spatialDevelopmentComplies
  decide

end LocalLaw.«辽宁省».«阜新市».«阜新市细河保护条例»
