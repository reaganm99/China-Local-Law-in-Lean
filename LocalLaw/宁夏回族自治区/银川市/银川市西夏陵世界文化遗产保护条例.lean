import Std

/- 《银川市西夏陵世界文化遗产保护条例》
银川市人民代表大会常务委员会 · 索引公布日 2026-06-03，施行日 2026-07-11
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市西夏陵世界文化遗产保护条例»

/- 原文
第十二条　西夏陵保护管理规划是西夏陵保护管理和阐释利用的依据，包含保护区域、保护对象、保护目标、保护要求、保护措施以及在展示、利用、监测、研究等方面的要求，并与国土空间规划、全国重点文物保护单位西夏陵保护规划等相衔接。
西夏陵保护管理规划划定的遗产区、缓冲区与全国重点文物保护单位西夏陵保护规划划定的保护范围、建设控制地带相衔接。
-/

/- 西夏陵保护管理规划的用途、内容和衔接。规划是保护管理和阐释利用的依据，应包含列明的保护内容以及展示、利用、监测、研究方面的要求，并与有关规划及相应区域划定衔接。 -/
inductive PlanningUse where
  | protectionManagement | interpretationUse | other

def isBasisFor : PlanningUse → Bool
  | .protectionManagement | .interpretationUse => true
  | .other => false

structure PlanContents where
  areas : Bool
  objects : Bool
  goals : Bool
  requirements : Bool
  measures : Bool
  display : Bool
  utilization : Bool
  monitoring : Bool
  research : Bool

def hasListedContents (c : PlanContents) : Bool :=
  c.areas && c.objects && c.goals && c.requirements && c.measures &&
    c.display && c.utilization && c.monitoring && c.research

def meetsListedAlignment (spatialPlan protectionPlan heritageArea bufferZone : Bool) : Bool :=
  spatialPlan && protectionPlan && heritageArea && bufferZone

theorem missing_buffer_alignment_fails (spatialPlan protectionPlan heritageArea : Bool) :
    meetsListedAlignment spatialPlan protectionPlan heritageArea false = false := by
  simp [meetsListedAlignment]

example : meetsListedAlignment true true true true = true := rfl
example : meetsListedAlignment true true false true = false := rfl
example : hasListedContents ⟨true, true, true, true, true, true, true, true, true⟩ = true := rfl
example : hasListedContents ⟨true, true, true, true, true, true, true, true, false⟩ = false := rfl

end LocalLaw.«宁夏回族自治区».«银川市».«银川市西夏陵世界文化遗产保护条例»
