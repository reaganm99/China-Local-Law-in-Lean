import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_d327951cded6_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_d327951cded6_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_d327951cded6_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_d327951cded6_2]
example : areaMatch_d327951cded6_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_d327951cded6_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_d327951cded6_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_d327951cded6_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第十条（节选）　文物保护单位保护范围内
特定区域内外与界线核定
-/
def areaMatch_68dcd8146f67_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_68dcd8146f67_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_68dcd8146f67_10 point zone day area within = true ↔ area "文物保护单位保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_68dcd8146f67_10]
example : areaMatch_68dcd8146f67_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_68dcd8146f67_10 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_68dcd8146f67_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_68dcd8146f67_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十九条（节选）　水利工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_8db6c6f9919e_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水利工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_8db6c6f9919e_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_8db6c6f9919e_19 point zone day area within = true ↔ area "水利工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_8db6c6f9919e_19]
example : areaMatch_8db6c6f9919e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_8db6c6f9919e_19 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_8db6c6f9919e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_8db6c6f9919e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_0bad8bc0616e_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_0bad8bc0616e_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_0bad8bc0616e_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_0bad8bc0616e_2]
example : areaMatch_0bad8bc0616e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_0bad8bc0616e_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_0bad8bc0616e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_0bad8bc0616e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十五条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_1ee7c0d77968_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_1ee7c0d77968_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1ee7c0d77968_15 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1ee7c0d77968_15]
example : areaMatch_1ee7c0d77968_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1ee7c0d77968_15 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1ee7c0d77968_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1ee7c0d77968_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
