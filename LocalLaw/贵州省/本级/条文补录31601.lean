import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第五十一条（节选）　自然保护区内
特定区域内外与界线核定
-/
def areaMatch_e79eae5b1b8a_51 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自然保护区" day = some zone ∧ within point zone day = some true)
theorem rule_e79eae5b1b8a_51 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e79eae5b1b8a_51 point zone day area within = true ↔ area "自然保护区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e79eae5b1b8a_51]
example : areaMatch_e79eae5b1b8a_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e79eae5b1b8a_51 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e79eae5b1b8a_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e79eae5b1b8a_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十四条（节选）　规划区内
特定区域内外与界线核定
-/
def areaMatch_92bb440979f4_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "规划区" day = some zone ∧ within point zone day = some true)
theorem rule_92bb440979f4_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_92bb440979f4_14 point zone day area within = true ↔ area "规划区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_92bb440979f4_14]
example : areaMatch_92bb440979f4_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_92bb440979f4_14 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_92bb440979f4_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_92bb440979f4_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第四十一条（节选）　文物保护单位的保护范围内
特定区域内外与界线核定
-/
def areaMatch_662daf1c56b6_41 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_662daf1c56b6_41 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_662daf1c56b6_41 point zone day area within = true ↔ area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_662daf1c56b6_41]
example : areaMatch_662daf1c56b6_41 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_662daf1c56b6_41 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_662daf1c56b6_41 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_662daf1c56b6_41 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_fc22918bcd9f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_fc22918bcd9f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_fc22918bcd9f_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_fc22918bcd9f_2]
example : areaMatch_fc22918bcd9f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_fc22918bcd9f_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_fc22918bcd9f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_fc22918bcd9f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_143ab9313683_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_143ab9313683_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_143ab9313683_4 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_143ab9313683_4]
example : areaMatch_143ab9313683_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_143ab9313683_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_143ab9313683_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_143ab9313683_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
