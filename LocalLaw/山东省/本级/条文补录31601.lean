import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_25adf47f94ad_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_25adf47f94ad_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_25adf47f94ad_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_25adf47f94ad_2]
example : areaMatch_25adf47f94ad_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_25adf47f94ad_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_25adf47f94ad_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_25adf47f94ad_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第四十九条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_ad20becafe1b_49 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_ad20becafe1b_49 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_ad20becafe1b_49 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_ad20becafe1b_49]
example : areaMatch_ad20becafe1b_49 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_ad20becafe1b_49 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_ad20becafe1b_49 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_ad20becafe1b_49 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十六条（节选）　保护范围内
特定区域内外与界线核定
-/
def areaMatch_765f52c60101_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_765f52c60101_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_765f52c60101_16 point zone day area within = true ↔ area "保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_765f52c60101_16]
example : areaMatch_765f52c60101_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_765f52c60101_16 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_765f52c60101_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_765f52c60101_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十九条（节选）　保护范围内
特定区域内外与界线核定
-/
def areaMatch_da4d6a09815e_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_da4d6a09815e_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_da4d6a09815e_19 point zone day area within = true ↔ area "保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_da4d6a09815e_19]
example : areaMatch_da4d6a09815e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_da4d6a09815e_19 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_da4d6a09815e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_da4d6a09815e_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十条（节选）　水工程管理范围内
特定区域内外与界线核定
-/
def areaMatch_9575b7730ced_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_9575b7730ced_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9575b7730ced_10 point zone day area within = true ↔ area "水工程管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9575b7730ced_10]
example : areaMatch_9575b7730ced_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9575b7730ced_10 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9575b7730ced_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9575b7730ced_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_e5fa8420741b_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_e5fa8420741b_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e5fa8420741b_3 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e5fa8420741b_3]
example : areaMatch_e5fa8420741b_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e5fa8420741b_3 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e5fa8420741b_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e5fa8420741b_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第三条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_f5adfa62d31a_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_f5adfa62d31a_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_f5adfa62d31a_3 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_f5adfa62d31a_3]
example : areaMatch_f5adfa62d31a_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_f5adfa62d31a_3 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_f5adfa62d31a_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_f5adfa62d31a_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
