import Std

/- 《太原市城市供水管理办法》
太原市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市供水管理办法»

/- 原文
第二十七条　居民用水应当抄表到户，计量收费。新建居民住宅应当在住宅单元的公共部位分户安装计量水表。
现有居民供水通过改造逐步实行水表出户、抄表到户。
-/

/- 新建居民住宅的分户计量。应在住宅单元公共部位分户安装计量水表。 -/
def newResidenceMetering (publicUnitArea individualMeters : Bool) : Bool :=
  publicUnitArea && individualMeters

theorem newResidenceMetering_iff (publicUnitArea individualMeters : Bool) :
    newResidenceMetering publicUnitArea individualMeters = true ↔
      publicUnitArea = true ∧ individualMeters = true := by
  cases publicUnitArea <;> cases individualMeters <;> decide

example : newResidenceMetering true true = true := by decide
example : newResidenceMetering true false = false := by decide
example : newResidenceMetering false true = false := by decide

/- 原文
第三十二条　二次供水设施外围三米内不得有污水管道，四米内不得有化粪池，十米内不得有渗水厕所、污水渗水坑、垃圾堆放点等污染源。
-/

/- 二次供水设施外围明确列举的污染源。以整厘米表示距离，分别检查污水管道、化粪池、渗水厕所、污水渗水坑和垃圾堆放点，按三米、四米、十米内不得存在处理。 -/
def waterSourceSpacing (sewer septic toilet pit waste : Nat) : Prop :=
  300 < sewer ∧ 400 < septic ∧ 1000 < toilet ∧ 1000 < pit ∧ 1000 < waste

theorem waterSourceSpacing_iff (sewer septic toilet pit waste : Nat)
    (hs : 300 < sewer) (ht : 400 < septic) :
    waterSourceSpacing sewer septic toilet pit waste ↔
      1000 < toilet ∧ 1000 < pit ∧ 1000 < waste := by
  constructor
  · intro h
    exact h.2.2
  · intro h
    exact ⟨hs, ht, h⟩

example : waterSourceSpacing 301 401 1001 1001 1001 := by
  unfold waterSourceSpacing
  decide

example : ¬ waterSourceSpacing 301 401 1001 1000 1001 := by
  unfold waterSourceSpacing
  decide

end LocalLaw.«山西省».«太原市».«太原市城市供水管理办法»
