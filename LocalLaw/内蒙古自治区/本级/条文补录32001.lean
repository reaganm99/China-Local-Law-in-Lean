import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第八条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_1c798feebd99_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_1c798feebd99_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1c798feebd99_8 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1c798feebd99_8]
example : areaMatch_1c798feebd99_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1c798feebd99_8 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1c798feebd99_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1c798feebd99_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第七条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_1ea174deb3c7_7 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_1ea174deb3c7_7 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1ea174deb3c7_7 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1ea174deb3c7_7]
example : areaMatch_1ea174deb3c7_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1ea174deb3c7_7 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1ea174deb3c7_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1ea174deb3c7_7 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_54f2369f4c56_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_54f2369f4c56_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_54f2369f4c56_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_54f2369f4c56_2]
example : areaMatch_54f2369f4c56_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_54f2369f4c56_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_54f2369f4c56_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_54f2369f4c56_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
