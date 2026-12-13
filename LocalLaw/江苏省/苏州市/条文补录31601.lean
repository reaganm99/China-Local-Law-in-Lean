import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四十八条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_f0485f73fb01_48 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_f0485f73fb01_48 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_f0485f73fb01_48 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_f0485f73fb01_48]
example : areaMatch_f0485f73fb01_48 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_f0485f73fb01_48 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_f0485f73fb01_48 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_f0485f73fb01_48 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
