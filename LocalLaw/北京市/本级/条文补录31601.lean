import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五条（节选）　本市行政区域内
行政区域与归属范围
-/
def areaMatch_a5d1e412c3da_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本市行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_a5d1e412c3da_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a5d1e412c3da_5 point zone day area within = true ↔ area "本市行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a5d1e412c3da_5]
example : areaMatch_a5d1e412c3da_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a5d1e412c3da_5 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a5d1e412c3da_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a5d1e412c3da_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二十六条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_2d953da17fac_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_2d953da17fac_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_2d953da17fac_26 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_2d953da17fac_26]
example : areaMatch_2d953da17fac_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_2d953da17fac_26 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_2d953da17fac_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_2d953da17fac_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十一条（节选）　本市行政区域内
行政区域与归属范围
-/
def areaMatch_5f1c931419f0_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本市行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5f1c931419f0_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5f1c931419f0_11 point zone day area within = true ↔ area "本市行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5f1c931419f0_11]
example : areaMatch_5f1c931419f0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5f1c931419f0_11 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5f1c931419f0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5f1c931419f0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十五条（节选）　本市行政区域内
行政区域与归属范围
-/
def areaMatch_5f1c931419f0_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本市行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5f1c931419f0_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5f1c931419f0_15 point zone day area within = true ↔ area "本市行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5f1c931419f0_15]
example : areaMatch_5f1c931419f0_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5f1c931419f0_15 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5f1c931419f0_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5f1c931419f0_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
