import Std

/- 《西安城墙保护条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
-/

namespace LocalLaw.«陕西省».«西安市».«西安城墙保护条例»

/- 原文
第九条　西安城墙保护范围为城墙墙体、城门，城墙内侧20米以内，城墙外侧至护城河外沿的区域和东、西、南、北城门内外侧的广场、绿地。
西安城墙建设控制地带为城墙内侧二十米至一百米的区域，以及护城河外沿以外一百八十米以内的区域。
-/

/- 城墙保护范围和建设控制地带。以整厘米计量距离；以内侧距离、护城河外沿以外距离及条文列举的实体和用地区分条件。内侧二十米同时符合两段条文的文字界限。 -/
def wallProtected (wallOrGate insideToMoatOuterEdge gatePlazaOrGreen : Bool)
    (innerDistanceCm : Option Nat) : Bool :=
  wallOrGate || insideToMoatOuterEdge || gatePlazaOrGreen ||
    (innerDistanceCm.any fun cm => decide (cm ≤ 2000))

def wallConstructionControlled (innerDistanceCm beyondMoatOuterEdgeCm : Option Nat) : Bool :=
  (innerDistanceCm.any fun cm => decide (2000 ≤ cm ∧ cm ≤ 10000)) ||
    (beyondMoatOuterEdgeCm.any fun cm => decide (cm ≤ 18000))

theorem innerTwentyMetersMeetsBothBoundaries :
    wallProtected false false false (some 2000) = true ∧
      wallConstructionControlled (some 2000) none = true := by decide

example : wallProtected false false true none = true := by decide
example : wallProtected false false false (some 2001) = false := by decide
example : wallConstructionControlled none (some 18000) = true := by decide
example : wallConstructionControlled none (some 18001) = false := by decide

/- 原文
第十一条　确需在保护范围内架设、安装与保护城墙无关的设施、设备，进行建设工程或者爆破、钻探、挖掘作业的，应当将实施方案报西安城墙管理机构审核并依照有关法律法规经批准后方可实施。
-/

/- 保护范围内确需设置与城墙保护无关的设施、设备的行政审核和批准。以确有需要、管理机构审核及依法批准作为所述事项实施的前置条件。 -/
def wallFacilityMayProceed (needed reviewed approved : Bool) : Bool :=
  needed && reviewed && approved

theorem wallFacilityWithoutApprovalCannotProceed (needed reviewed : Bool) :
    wallFacilityMayProceed needed reviewed false = false := by
  simp [wallFacilityMayProceed]

example : wallFacilityMayProceed true true true = true := by decide
example : wallFacilityMayProceed true false true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安城墙保护条例»
