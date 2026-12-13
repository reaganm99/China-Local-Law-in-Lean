import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_6747831494dc_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_6747831494dc_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_6747831494dc_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_6747831494dc_2]
example : areaMatch_6747831494dc_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_6747831494dc_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_6747831494dc_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_6747831494dc_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_f5708e579131_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_f5708e579131_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_f5708e579131_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_f5708e579131_2]
example : areaMatch_f5708e579131_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_f5708e579131_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_f5708e579131_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_f5708e579131_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二十九条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_a9879d8c88d0_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_a9879d8c88d0_29 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a9879d8c88d0_29 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a9879d8c88d0_29]
example : areaMatch_a9879d8c88d0_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a9879d8c88d0_29 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a9879d8c88d0_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a9879d8c88d0_29 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第八条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_af4a7468d5b3_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_af4a7468d5b3_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_af4a7468d5b3_8 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_af4a7468d5b3_8]
example : areaMatch_af4a7468d5b3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_af4a7468d5b3_8 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_af4a7468d5b3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_af4a7468d5b3_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十二条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_af4a7468d5b3_12 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_af4a7468d5b3_12 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_af4a7468d5b3_12 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_af4a7468d5b3_12]
example : areaMatch_af4a7468d5b3_12 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_af4a7468d5b3_12 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_af4a7468d5b3_12 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_af4a7468d5b3_12 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_462d6246078b_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_462d6246078b_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_462d6246078b_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_462d6246078b_2]
example : areaMatch_462d6246078b_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_462d6246078b_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_462d6246078b_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_462d6246078b_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_ebdd3694c9a4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_ebdd3694c9a4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_ebdd3694c9a4_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_ebdd3694c9a4_2]
example : areaMatch_ebdd3694c9a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_ebdd3694c9a4_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_ebdd3694c9a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_ebdd3694c9a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_2076cf565ee9_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_2076cf565ee9_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_2076cf565ee9_4 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_2076cf565ee9_4]
example : areaMatch_2076cf565ee9_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_2076cf565ee9_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_2076cf565ee9_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_2076cf565ee9_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
