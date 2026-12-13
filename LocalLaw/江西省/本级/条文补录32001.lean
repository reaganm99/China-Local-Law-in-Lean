import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第九条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_a2d805f53855_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_a2d805f53855_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a2d805f53855_9 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a2d805f53855_9]
example : areaMatch_a2d805f53855_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a2d805f53855_9 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a2d805f53855_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a2d805f53855_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
