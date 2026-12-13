import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_bed2130fce79_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_bed2130fce79_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_bed2130fce79_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_bed2130fce79_2]
example : areaMatch_bed2130fce79_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_bed2130fce79_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_bed2130fce79_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_bed2130fce79_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第八条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_767fbe7d3fb1_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_767fbe7d3fb1_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_767fbe7d3fb1_8 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_767fbe7d3fb1_8]
example : areaMatch_767fbe7d3fb1_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_767fbe7d3fb1_8 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_767fbe7d3fb1_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_767fbe7d3fb1_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
