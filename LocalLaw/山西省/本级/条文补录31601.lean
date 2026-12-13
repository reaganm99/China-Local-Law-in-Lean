import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十四条（节选）　本辖区内
行政区域与归属范围
-/
def areaMatch_01a905e14c02_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本辖区" day = some zone ∧ within point zone day = some true)
theorem rule_01a905e14c02_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_01a905e14c02_24 point zone day area within = true ↔ area "本辖区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_01a905e14c02_24]
example : areaMatch_01a905e14c02_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_01a905e14c02_24 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_01a905e14c02_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_01a905e14c02_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十二条（节选）　水工程管理范围内
特定区域内外与界线核定
-/
def areaMatch_3de1d05ccfc0_22 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_3de1d05ccfc0_22 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_3de1d05ccfc0_22 point zone day area within = true ↔ area "水工程管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_3de1d05ccfc0_22]
example : areaMatch_3de1d05ccfc0_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_3de1d05ccfc0_22 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_3de1d05ccfc0_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_3de1d05ccfc0_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十三条（节选）　水工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_3de1d05ccfc0_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_3de1d05ccfc0_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_3de1d05ccfc0_23 point zone day area within = true ↔ area "水工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_3de1d05ccfc0_23]
example : areaMatch_3de1d05ccfc0_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_3de1d05ccfc0_23 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_3de1d05ccfc0_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_3de1d05ccfc0_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_71629d58bdc4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_71629d58bdc4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_71629d58bdc4_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_71629d58bdc4_2]
example : areaMatch_71629d58bdc4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_71629d58bdc4_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_71629d58bdc4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_71629d58bdc4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
