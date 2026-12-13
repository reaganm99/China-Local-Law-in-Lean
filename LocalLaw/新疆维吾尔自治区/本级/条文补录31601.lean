import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第四条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_379f0cf36cae_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_379f0cf36cae_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_379f0cf36cae_4 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_379f0cf36cae_4]
example : areaMatch_379f0cf36cae_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_379f0cf36cae_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_379f0cf36cae_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_379f0cf36cae_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十七条（节选）　自治区境内
行政区域与归属范围
-/
def areaMatch_570a15be391c_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区境" day = some zone ∧ within point zone day = some true)
theorem rule_570a15be391c_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_570a15be391c_17 point zone day area within = true ↔ area "自治区境" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_570a15be391c_17]
example : areaMatch_570a15be391c_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_570a15be391c_17 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_570a15be391c_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_570a15be391c_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十八条（节选）　物业管理区域内
特定区域内外与界线核定
-/
def areaMatch_4ff48313a194_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "物业管理区域" day = some zone ∧ within point zone day = some true)
theorem rule_4ff48313a194_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_4ff48313a194_18 point zone day area within = true ↔ area "物业管理区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_4ff48313a194_18]
example : areaMatch_4ff48313a194_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_4ff48313a194_18 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_4ff48313a194_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_4ff48313a194_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_262cd64c1084_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_262cd64c1084_10 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_262cd64c1084_10 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_262cd64c1084_10]
example : areaMatch_262cd64c1084_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_262cd64c1084_10 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_262cd64c1084_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_262cd64c1084_10 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_2931ddd6b3a4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_2931ddd6b3a4_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_2931ddd6b3a4_2 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_2931ddd6b3a4_2]
example : areaMatch_2931ddd6b3a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_2931ddd6b3a4_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_2931ddd6b3a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_2931ddd6b3a4_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十八条（节选）　自治区行政区域内
行政区域与归属范围
-/
def areaMatch_5b2bb085cd4e_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自治区行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5b2bb085cd4e_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5b2bb085cd4e_18 point zone day area within = true ↔ area "自治区行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5b2bb085cd4e_18]
example : areaMatch_5b2bb085cd4e_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5b2bb085cd4e_18 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5b2bb085cd4e_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5b2bb085cd4e_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第九条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_a07bc7351f03_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_a07bc7351f03_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a07bc7351f03_9 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a07bc7351f03_9]
example : areaMatch_a07bc7351f03_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a07bc7351f03_9 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a07bc7351f03_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a07bc7351f03_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第九条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_5e04ada246c0_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_5e04ada246c0_9 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5e04ada246c0_9 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5e04ada246c0_9]
example : areaMatch_5e04ada246c0_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5e04ada246c0_9 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5e04ada246c0_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5e04ada246c0_9 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
