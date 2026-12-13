import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第六条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_53433dbe71d5_6 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_53433dbe71d5_6 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_53433dbe71d5_6 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_53433dbe71d5_6]
example : areaMatch_53433dbe71d5_6 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_53433dbe71d5_6 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_53433dbe71d5_6 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_53433dbe71d5_6 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_e68acf1bd3be_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_e68acf1bd3be_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e68acf1bd3be_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e68acf1bd3be_2]
example : areaMatch_e68acf1bd3be_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e68acf1bd3be_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e68acf1bd3be_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e68acf1bd3be_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第二十六条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_e68acf1bd3be_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_e68acf1bd3be_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e68acf1bd3be_26 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e68acf1bd3be_26]
example : areaMatch_e68acf1bd3be_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e68acf1bd3be_26 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e68acf1bd3be_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e68acf1bd3be_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区民用爆炸物品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21944196dec
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_b385f943b587_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_b385f943b587_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_b385f943b587_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_b385f943b587_2]
example : areaMatch_b385f943b587_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_b385f943b587_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_b385f943b587_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_b385f943b587_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
