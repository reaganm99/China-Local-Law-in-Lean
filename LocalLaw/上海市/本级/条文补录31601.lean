import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第六十五条（节选）　本市行政区域内
行政区域与归属范围
-/
def areaMatch_5179785fa92b_65 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本市行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5179785fa92b_65 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5179785fa92b_65 point zone day area within = true ↔ area "本市行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5179785fa92b_65]
example : areaMatch_5179785fa92b_65 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5179785fa92b_65 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5179785fa92b_65 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5179785fa92b_65 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二条（节选）　本市行政区域内
行政区域与归属范围
-/
def areaMatch_59b5edb871ff_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本市行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_59b5edb871ff_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_59b5edb871ff_2 point zone day area within = true ↔ area "本市行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_59b5edb871ff_2]
example : areaMatch_59b5edb871ff_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_59b5edb871ff_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_59b5edb871ff_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_59b5edb871ff_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十条（节选）　本辖区内
行政区域与归属范围
-/
def areaMatch_014077948906_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本辖区" day = some zone ∧ within point zone day = some true)
theorem rule_014077948906_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_014077948906_10 point zone day area within = true ↔ area "本辖区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_014077948906_10]
example : areaMatch_014077948906_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_014077948906_10 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_014077948906_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_014077948906_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第七条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_7e9c7fa3b794_7 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_7e9c7fa3b794_7 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_7e9c7fa3b794_7 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_7e9c7fa3b794_7]
example : areaMatch_7e9c7fa3b794_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_7e9c7fa3b794_7 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_7e9c7fa3b794_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_7e9c7fa3b794_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十一条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_7e9c7fa3b794_21 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_7e9c7fa3b794_21 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_7e9c7fa3b794_21 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_7e9c7fa3b794_21]
example : areaMatch_7e9c7fa3b794_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_7e9c7fa3b794_21 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_7e9c7fa3b794_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_7e9c7fa3b794_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
