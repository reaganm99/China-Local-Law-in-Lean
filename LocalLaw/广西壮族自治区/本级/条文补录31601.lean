import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第二条（节选）　本自治区行政区域内
行政区域与归属范围
-/
def areaMatch_3e6731c08208_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_3e6731c08208_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_3e6731c08208_2 point zone day area within = true ↔ area "本自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_3e6731c08208_2]
example : areaMatch_3e6731c08208_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_3e6731c08208_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_3e6731c08208_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_3e6731c08208_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第五条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_5d3eb1b531dd_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5d3eb1b531dd_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5d3eb1b531dd_5 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5d3eb1b531dd_5]
example : areaMatch_5d3eb1b531dd_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5d3eb1b531dd_5 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5d3eb1b531dd_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5d3eb1b531dd_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二条（节选）　本自治区行政区域内
行政区域与归属范围
-/
def areaMatch_cc06983fe49c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_cc06983fe49c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_cc06983fe49c_2 point zone day area within = true ↔ area "本自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_cc06983fe49c_2]
example : areaMatch_cc06983fe49c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_cc06983fe49c_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_cc06983fe49c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_cc06983fe49c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十一条（节选）　文物保护单位的保护范围内
特定区域内外与界线核定
-/
def areaMatch_9a7551d8aa07_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_9a7551d8aa07_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9a7551d8aa07_11 point zone day area within = true ↔ area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9a7551d8aa07_11]
example : areaMatch_9a7551d8aa07_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9a7551d8aa07_11 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9a7551d8aa07_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9a7551d8aa07_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十三条（节选）　文物保护单位的保护范围内
特定区域内外与界线核定
-/
def areaMatch_9a7551d8aa07_33 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_9a7551d8aa07_33 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9a7551d8aa07_33 point zone day area within = true ↔ area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9a7551d8aa07_33]
example : areaMatch_9a7551d8aa07_33 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9a7551d8aa07_33 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9a7551d8aa07_33 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9a7551d8aa07_33 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第二条（节选）　本自治区行政区域内
行政区域与归属范围
-/
def areaMatch_869e5ca53212_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_869e5ca53212_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_869e5ca53212_2 point zone day area within = true ↔ area "本自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_869e5ca53212_2]
example : areaMatch_869e5ca53212_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_869e5ca53212_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_869e5ca53212_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_869e5ca53212_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二条（节选）　本自治区行政区域内
行政区域与归属范围
-/
def areaMatch_7bc53df7de51_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_7bc53df7de51_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_7bc53df7de51_2 point zone day area within = true ↔ area "本自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_7bc53df7de51_2]
example : areaMatch_7bc53df7de51_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_7bc53df7de51_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_7bc53df7de51_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_7bc53df7de51_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十八条（节选）　本自治区行政区域内
行政区域与归属范围
-/
def areaMatch_0e9ac936dafa_38 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_0e9ac936dafa_38 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_0e9ac936dafa_38 point zone day area within = true ↔ area "本自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_0e9ac936dafa_38]
example : areaMatch_0e9ac936dafa_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_0e9ac936dafa_38 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_0e9ac936dafa_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_0e9ac936dafa_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
