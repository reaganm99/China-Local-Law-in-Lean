import Std

/- 《苏州市阳澄湖水源水质保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例»

/- 原文
第二十六条　禁止将保护区内的土地、建筑物、构筑物以及其他设施出租给单位或者个人，从事违反本条例的开发建设、生产经营或者其他活动。
-/

/- 保护区内设施及用地出租。不得将保护区内土地、建筑物、构筑物或其他设施出租给单位或个人用于违反本条例的活动 -/
def protectedAreaLeaseProhibited (inArea leased forViolatingActivity : Bool) : Bool :=
  inArea && leased && forViolatingActivity

theorem violatingProtectedAreaLeaseIsProhibited :
    protectedAreaLeaseProhibited true true true = true := rfl

example : protectedAreaLeaseProhibited true true true = true := by decide
example : protectedAreaLeaseProhibited true true false = false := by decide
example : protectedAreaLeaseProhibited false true true = false := by decide

/- 原文
第二十九条　保护区内的池塘养殖尾水排放执行国家、省有关标准。
建立和实行规模以上池塘养殖尾水排放、清塘污泥备案制度。
-/

/- 池塘养殖尾水排放和清塘污泥备案。保护区内池塘养殖尾水排放适用国家及省有关标准，并对规模以上池塘养殖尾水排放和清塘污泥实行备案 -/
inductive PondActivity where
  | tailwaterDischarge
  | pondCleaningSludge

def tailwaterStandardsApply (inArea : Bool) : PondActivity → Bool
  | .tailwaterDischarge => inArea
  | .pondCleaningSludge => false

def pondFilingApplies (inArea meetsScale : Bool) (_ : PondActivity) : Bool :=
  inArea && meetsScale

theorem smallPondTailwaterRemainsSubjectToStandards :
    tailwaterStandardsApply true .tailwaterDischarge = true ∧
    pondFilingApplies true false .tailwaterDischarge = false := by decide

example : pondFilingApplies true true .pondCleaningSludge = true := by decide
example : pondFilingApplies true false .pondCleaningSludge = false := by decide
example : tailwaterStandardsApply false .tailwaterDischarge = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例»


/- 《苏州市阳澄湖水源水质保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例».Extra10

/- 原文
第十条　一级保护区：以阳澄湖集中式供水取水口为中心、半径五百米范围内的水域和陆域；傀儡湖、野尤泾水域以及傀儡湖沿岸至顺堤河外侧范围内的水域和陆域。
-/

/- 全文。取水口半径500米范围及其他明确水陆域纳入一级区。 -/
def primaryZone10 (distanceMeters : Nat) (kuilaiOrYeyouWater kuilaiRiparianExtent : Bool) : Bool :=
  decide (distanceMeters ≤ 500) || kuilaiOrYeyouWater || kuilaiRiparianExtent
theorem intakeRadiusBoundary10 : primaryZone10 500 false false = true := by decide
example : primaryZone10 501 true false = true := by decide
example : primaryZone10 501 false false = false := by decide

/- 原文
第十一条　二级保护区：阳澄湖、傀儡湖以及沿岸纵深一千米的水域和陆域；上述范围内已划为一级保护区的除外。
-/

/- 全文。阳澄湖、傀儡湖及沿岸纵深1000米适用二级保护，排除一级区。 -/
def secondaryZone11 (inNamedWater adjacentLandOrWater primaryZone : Bool) (depth : Nat) : Bool :=
  !primaryZone && (inNamedWater || (adjacentLandOrWater && decide (depth ≤ 1000)))
theorem secondaryDepthBoundary11 : secondaryZone11 false true false 1000 = true := by decide
example : secondaryZone11 false true false 1001 = false := by decide
example : secondaryZone11 true true true 1000 = false := by decide

/- 原文
第十二条　三级保护区：西至元和塘，东至张家港河（自张家港河与元和塘交接处往张家港河至昆山西仓基河与娄江交接处止），南到娄江（自市区外城河齐门始，经娄门沿娄江至昆山西仓基河与娄江交接处止），上述水域及其所围绕的三角地区已划为一、二级保护区的除外；市区外城河齐门至糖坊湾桥向南纵深二千米以及自娄门沿娄江至昆山西仓基河止向南纵深五百米范围内的水域和陆域；张家港河（下浜至西湖泾桥段）、张家港河下浜处折向厍浜至沙家浜镇小河与尤泾塘所包围的水域和陆域。
-/

/- 全文。三角区扣除一二级，齐门至糖坊湾桥南侧2000米，娄门至西仓基河南侧500米及其余所列河段包围范围属于三级。 -/
def tertiaryZone12
    (triangle higherZone qimenSouth loumenSouth otherNamedWaterOrEnclosure : Bool)
    (depth : Nat) : Bool :=
  (triangle && !higherZone) || (qimenSouth && decide (depth ≤ 2000)) ||
  (loumenSouth && decide (depth ≤ 500)) || otherNamedWaterOrEnclosure
theorem tertiaryDepthBoundary12 : tertiaryZone12 false false true false false 2000 = true := by decide
example : tertiaryZone12 false false false true false 500 = true := by decide
example : tertiaryZone12 false false false true false 501 = false := by decide
example : tertiaryZone12 true true false false false 0 = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例».Extra10
