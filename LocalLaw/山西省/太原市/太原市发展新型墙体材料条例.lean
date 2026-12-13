import Std

/- 《太原市发展新型墙体材料条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
-/

namespace LocalLaw.«山西省».«太原市».«太原市发展新型墙体材料条例»

/- 原文
第二十条　在本市城市规划区域内,所有新建、改建、扩建的建筑工程应当按照要求保质保量使用新型墙体材料。
在本市城市规划区域外，属于政府投资和补贴的建筑工程应当按照要求保质保量使用新型墙体材料。
在本市城市规划区域外，非政府投资和补贴的建筑工程提倡使用新型墙体材料，逐步减少使用粘土砖。
-/

/- 建筑工程使用新型墙体材料。规划区域内新改扩建工程须按要求使用，区域外政府投资或补贴工程须按要求使用 -/
def wallMaterialsRequired (inside newOrAlteredOrExpanded governmentFunded governmentSubsidized : Bool) : Bool :=
  if inside then newOrAlteredOrExpanded else governmentFunded || governmentSubsidized

theorem wallMaterialsOutsideIff (funded subsidized : Bool) :
    wallMaterialsRequired false false funded subsidized = true ↔
      funded = true ∨ subsidized = true := by
  cases funded <;> cases subsidized <;> decide

example : wallMaterialsRequired true true false false = true := by decide
example : wallMaterialsRequired false true false true = true := by decide
example : wallMaterialsRequired false true false false = false := by decide

/- 原文
第二十三条　在本市城市规划区域内因保护文物或者其他特殊情况需要使用粘土砖的，应当经市新型墙体材料行政主管部门批准。
[第四章 服务与管理]{.mark}
-/

/- 规划区域内特殊情形使用粘土砖。保护文物或其他特殊情况确需使用粘土砖时应经市主管部门批准 -/
def clayBrickApprovalRequired (inside needsClayBricks heritage otherSpecial : Bool) : Bool :=
  inside && needsClayBricks && (heritage || otherSpecial)

theorem heritageNeedRequiresApproval (otherSpecial : Bool) :
    clayBrickApprovalRequired true true true otherSpecial = true := by
  rfl

example : clayBrickApprovalRequired true true false true = true := by decide
example : clayBrickApprovalRequired true false true false = false := by decide
example : clayBrickApprovalRequired false true true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市发展新型墙体材料条例»
