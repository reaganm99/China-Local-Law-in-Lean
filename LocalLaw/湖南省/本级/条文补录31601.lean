import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十九条（节选）　水工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_85db4955626b_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_85db4955626b_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_85db4955626b_19 point zone day area within = true ↔ area "水工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_85db4955626b_19]
example : areaMatch_85db4955626b_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_85db4955626b_19 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_85db4955626b_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_85db4955626b_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_6541e4dba106_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_6541e4dba106_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_6541e4dba106_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_6541e4dba106_2]
example : areaMatch_6541e4dba106_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_6541e4dba106_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_6541e4dba106_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_6541e4dba106_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_0dada6e1046a_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_0dada6e1046a_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_0dada6e1046a_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_0dada6e1046a_2]
example : areaMatch_0dada6e1046a_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_0dada6e1046a_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_0dada6e1046a_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_0dada6e1046a_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_fd04f3864540_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_fd04f3864540_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_fd04f3864540_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_fd04f3864540_2]
example : areaMatch_fd04f3864540_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_fd04f3864540_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_fd04f3864540_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_fd04f3864540_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二条（节选）　本省境内
行政区域与归属范围
-/
def areaMatch_34c58cabc6c3_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省境" day = some zone ∧ within point zone day = some true)
theorem rule_34c58cabc6c3_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_34c58cabc6c3_2 point zone day area within = true ↔ area "本省境" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_34c58cabc6c3_2]
example : areaMatch_34c58cabc6c3_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_34c58cabc6c3_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_34c58cabc6c3_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_34c58cabc6c3_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
