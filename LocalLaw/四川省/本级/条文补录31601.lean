import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第五十二条（节选）　城市规划区内
特定区域内外与界线核定
-/
def areaMatch_2ae89507143a_52 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "城市规划区" day = some zone ∧ within point zone day = some true)
theorem rule_2ae89507143a_52 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_2ae89507143a_52 point zone day area within = true ↔ area "城市规划区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_2ae89507143a_52]
example : areaMatch_2ae89507143a_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_2ae89507143a_52 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_2ae89507143a_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_2ae89507143a_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十九条（节选）　水利工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_1ef748246169_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水利工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_1ef748246169_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1ef748246169_29 point zone day area within = true ↔ area "水利工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1ef748246169_29]
example : areaMatch_1ef748246169_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1ef748246169_29 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1ef748246169_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1ef748246169_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十八条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_931a7814ace7_28 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_931a7814ace7_28 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_931a7814ace7_28 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_931a7814ace7_28]
example : areaMatch_931a7814ace7_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_931a7814ace7_28 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_931a7814ace7_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_931a7814ace7_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第三十九条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_1cb93e0d50bb_39 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_1cb93e0d50bb_39 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1cb93e0d50bb_39 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1cb93e0d50bb_39]
example : areaMatch_1cb93e0d50bb_39 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1cb93e0d50bb_39 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1cb93e0d50bb_39 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1cb93e0d50bb_39 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第二十九条（节选）　风景名胜区内
特定区域内外与界线核定
-/
def areaMatch_176ca4b79cef_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "风景名胜区" day = some zone ∧ within point zone day = some true)
theorem rule_176ca4b79cef_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_176ca4b79cef_29 point zone day area within = true ↔ area "风景名胜区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_176ca4b79cef_29]
example : areaMatch_176ca4b79cef_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_176ca4b79cef_29 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_176ca4b79cef_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_176ca4b79cef_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
