import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十一条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_7e82613b92be_31 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_7e82613b92be_31 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_7e82613b92be_31 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_7e82613b92be_31]
example : areaMatch_7e82613b92be_31 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_7e82613b92be_31 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_7e82613b92be_31 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_7e82613b92be_31 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_4a2c796ccf81_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_4a2c796ccf81_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_4a2c796ccf81_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_4a2c796ccf81_2]
example : areaMatch_4a2c796ccf81_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_4a2c796ccf81_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_4a2c796ccf81_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_4a2c796ccf81_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_3d6bc906a97c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_3d6bc906a97c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_3d6bc906a97c_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_3d6bc906a97c_2]
example : areaMatch_3d6bc906a97c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_3d6bc906a97c_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_3d6bc906a97c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_3d6bc906a97c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第五条（节选）　自治区境内
行政区域与归属范围
-/
def areaMatch_c16c85cf3155_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区境" day = some zone ∧ within point zone day = some true)
theorem rule_c16c85cf3155_5 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_c16c85cf3155_5 point zone day area within = true ↔ area "自治区境" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_c16c85cf3155_5]
example : areaMatch_c16c85cf3155_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_c16c85cf3155_5 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_c16c85cf3155_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_c16c85cf3155_5 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第十四条（节选）　文物保护单位的保护范围内
特定区域内外与界线核定
-/
def areaMatch_c16c85cf3155_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_c16c85cf3155_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_c16c85cf3155_14 point zone day area within = true ↔ area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_c16c85cf3155_14]
example : areaMatch_c16c85cf3155_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_c16c85cf3155_14 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_c16c85cf3155_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_c16c85cf3155_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十四条（节选）　自治区境内
行政区域与归属范围
-/
def areaMatch_1c7120a31bcb_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区境" day = some zone ∧ within point zone day = some true)
theorem rule_1c7120a31bcb_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1c7120a31bcb_24 point zone day area within = true ↔ area "自治区境" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1c7120a31bcb_24]
example : areaMatch_1c7120a31bcb_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1c7120a31bcb_24 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1c7120a31bcb_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1c7120a31bcb_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十六条（节选）　水工程管理范围内
特定区域内外与界线核定
-/
def areaMatch_1c7120a31bcb_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_1c7120a31bcb_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_1c7120a31bcb_26 point zone day area within = true ↔ area "水工程管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_1c7120a31bcb_26]
example : areaMatch_1c7120a31bcb_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_1c7120a31bcb_26 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_1c7120a31bcb_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_1c7120a31bcb_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_031f7a523a6c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_031f7a523a6c_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_031f7a523a6c_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_031f7a523a6c_2]
example : areaMatch_031f7a523a6c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_031f7a523a6c_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_031f7a523a6c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_031f7a523a6c_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
