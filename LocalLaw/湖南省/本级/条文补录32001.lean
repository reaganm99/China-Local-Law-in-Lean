import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国军事设施保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a5419a85ce8
原文节选
第二十条（节选）　市区外
特定区域内外与界线核定
-/
def areaMatch_99c123dc9228_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "市区" day = some zone ∧ within point zone day = some false)
theorem rule_99c123dc9228_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_99c123dc9228_20 point zone day area within = true ↔ area "市区" day = some zone ∧ within point zone day = some false := by
  simp [areaMatch_99c123dc9228_20]
example : areaMatch_99c123dc9228_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = true := by decide
example : areaMatch_99c123dc9228_20 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_99c123dc9228_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_99c123dc9228_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
