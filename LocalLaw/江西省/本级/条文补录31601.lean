import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第二十条（节选）　城市规划区内
特定区域内外与界线核定
-/
def areaMatch_5d2f0703a737_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "城市规划区" day = some zone ∧ within point zone day = some true)
theorem rule_5d2f0703a737_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5d2f0703a737_20 point zone day area within = true ↔ area "城市规划区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5d2f0703a737_20]
example : areaMatch_5d2f0703a737_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5d2f0703a737_20 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5d2f0703a737_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5d2f0703a737_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第二十条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_2928b3afe208_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_2928b3afe208_20 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_2928b3afe208_20 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_2928b3afe208_20]
example : areaMatch_2928b3afe208_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_2928b3afe208_20 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_2928b3afe208_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_2928b3afe208_20 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_4fc0fa2ae057_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_4fc0fa2ae057_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_4fc0fa2ae057_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_4fc0fa2ae057_2]
example : areaMatch_4fc0fa2ae057_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_4fc0fa2ae057_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_4fc0fa2ae057_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_4fc0fa2ae057_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二条（节选）　本省境内
行政区域与归属范围
-/
def areaMatch_ef334dbfde52_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省境" day = some zone ∧ within point zone day = some true)
theorem rule_ef334dbfde52_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_ef334dbfde52_2 point zone day area within = true ↔ area "本省境" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_ef334dbfde52_2]
example : areaMatch_ef334dbfde52_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_ef334dbfde52_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_ef334dbfde52_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_ef334dbfde52_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_bbfd0346473f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_bbfd0346473f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_bbfd0346473f_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_bbfd0346473f_2]
example : areaMatch_bbfd0346473f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_bbfd0346473f_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_bbfd0346473f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_bbfd0346473f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十条（节选）　河道管理范围内
特定区域内外与界线核定
-/
def areaMatch_228549236539_30 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "河道管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_228549236539_30 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_228549236539_30 point zone day area within = true ↔ area "河道管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_228549236539_30]
example : areaMatch_228549236539_30 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_228549236539_30 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_228549236539_30 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_228549236539_30 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第五十一条（节选）　森林公园内
特定区域内外与界线核定
-/
def areaMatch_017f367cf7cb_51 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "森林公园" day = some zone ∧ within point zone day = some true)
theorem rule_017f367cf7cb_51 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_017f367cf7cb_51 point zone day area within = true ↔ area "森林公园" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_017f367cf7cb_51]
example : areaMatch_017f367cf7cb_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_017f367cf7cb_51 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_017f367cf7cb_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_017f367cf7cb_51 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十二条（节选）　物业管理区域内
特定区域内外与界线核定
-/
def areaMatch_6f620ce6e5e2_62 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "物业管理区域" day = some zone ∧ within point zone day = some true)
theorem rule_6f620ce6e5e2_62 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_6f620ce6e5e2_62 point zone day area within = true ↔ area "物业管理区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_6f620ce6e5e2_62]
example : areaMatch_6f620ce6e5e2_62 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_6f620ce6e5e2_62 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_6f620ce6e5e2_62 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_6f620ce6e5e2_62 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_4cf6228e3d8f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_4cf6228e3d8f_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_4cf6228e3d8f_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_4cf6228e3d8f_2]
example : areaMatch_4cf6228e3d8f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_4cf6228e3d8f_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_4cf6228e3d8f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_4cf6228e3d8f_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第四十三条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_43fb2cfbb66b_43 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_43fb2cfbb66b_43 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_43fb2cfbb66b_43 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_43fb2cfbb66b_43]
example : areaMatch_43fb2cfbb66b_43 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_43fb2cfbb66b_43 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_43fb2cfbb66b_43 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_43fb2cfbb66b_43 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第十四条（节选）　水利工程管理范围内
特定区域内外与界线核定
-/
def areaMatch_8b6d3b098901_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水利工程管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_8b6d3b098901_14 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_8b6d3b098901_14 point zone day area within = true ↔ area "水利工程管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_8b6d3b098901_14]
example : areaMatch_8b6d3b098901_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_8b6d3b098901_14 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_8b6d3b098901_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_8b6d3b098901_14 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
