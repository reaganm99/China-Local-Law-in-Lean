import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第十三条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_f912aa76fab2_13 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_f912aa76fab2_13 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_f912aa76fab2_13 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_f912aa76fab2_13]
example : areaMatch_f912aa76fab2_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_f912aa76fab2_13 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_f912aa76fab2_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_f912aa76fab2_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十七条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_788e56ce49a4_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_788e56ce49a4_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_788e56ce49a4_17 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_788e56ce49a4_17]
example : areaMatch_788e56ce49a4_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_788e56ce49a4_17 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_788e56ce49a4_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_788e56ce49a4_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_470db5baf8b0_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_470db5baf8b0_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_470db5baf8b0_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_470db5baf8b0_2]
example : areaMatch_470db5baf8b0_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_470db5baf8b0_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_470db5baf8b0_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_470db5baf8b0_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第十一条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_470db5baf8b0_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_470db5baf8b0_11 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_470db5baf8b0_11 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_470db5baf8b0_11]
example : areaMatch_470db5baf8b0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_470db5baf8b0_11 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_470db5baf8b0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_470db5baf8b0_11 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十六条（节选）　河道管理范围内
特定区域内外与界线核定
-/
def areaMatch_219ff7648ca9_56 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "河道管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_219ff7648ca9_56 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_219ff7648ca9_56 point zone day area within = true ↔ area "河道管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_219ff7648ca9_56]
example : areaMatch_219ff7648ca9_56 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_219ff7648ca9_56 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_219ff7648ca9_56 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_219ff7648ca9_56 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第八条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_8459f33416d3_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_8459f33416d3_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_8459f33416d3_8 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_8459f33416d3_8]
example : areaMatch_8459f33416d3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_8459f33416d3_8 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_8459f33416d3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_8459f33416d3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十条（节选）　保护区内
特定区域内外与界线核定
-/
def areaMatch_9c86af92abd7_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "保护区" day = some zone ∧ within point zone day = some true)
theorem rule_9c86af92abd7_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9c86af92abd7_20 point zone day area within = true ↔ area "保护区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9c86af92abd7_20]
example : areaMatch_9c86af92abd7_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9c86af92abd7_20 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9c86af92abd7_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9c86af92abd7_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第四条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_c55ebd8bb030_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_c55ebd8bb030_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_c55ebd8bb030_4 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_c55ebd8bb030_4]
example : areaMatch_c55ebd8bb030_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_c55ebd8bb030_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_c55ebd8bb030_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_c55ebd8bb030_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十三条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_5cb5a7048bcc_13 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_5cb5a7048bcc_13 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5cb5a7048bcc_13 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5cb5a7048bcc_13]
example : areaMatch_5cb5a7048bcc_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5cb5a7048bcc_13 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5cb5a7048bcc_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5cb5a7048bcc_13 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
