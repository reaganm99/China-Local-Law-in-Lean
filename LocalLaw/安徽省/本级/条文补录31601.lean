import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第五十二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_a57eea822575_52 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_a57eea822575_52 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a57eea822575_52 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a57eea822575_52]
example : areaMatch_a57eea822575_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a57eea822575_52 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a57eea822575_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a57eea822575_52 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_9dac0ab1fb2e_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_9dac0ab1fb2e_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9dac0ab1fb2e_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9dac0ab1fb2e_2]
example : areaMatch_9dac0ab1fb2e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9dac0ab1fb2e_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9dac0ab1fb2e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9dac0ab1fb2e_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十六条（节选）　规划区内
特定区域内外与界线核定
-/
def areaMatch_c6e0413dde15_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "规划区" day = some zone ∧ within point zone day = some true)
theorem rule_c6e0413dde15_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_c6e0413dde15_16 point zone day area within = true ↔ area "规划区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_c6e0413dde15_16]
example : areaMatch_c6e0413dde15_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_c6e0413dde15_16 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_c6e0413dde15_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_c6e0413dde15_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_b50419df9aef_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_b50419df9aef_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_b50419df9aef_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_b50419df9aef_2]
example : areaMatch_b50419df9aef_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_b50419df9aef_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_b50419df9aef_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_b50419df9aef_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十八条（节选）　保护范围内
特定区域内外与界线核定
-/
def areaMatch_e721475e534e_38 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_e721475e534e_38 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e721475e534e_38 point zone day area within = true ↔ area "保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e721475e534e_38]
example : areaMatch_e721475e534e_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e721475e534e_38 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e721475e534e_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e721475e534e_38 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第十六条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_95cb8e645411_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_95cb8e645411_16 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_95cb8e645411_16 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_95cb8e645411_16]
example : areaMatch_95cb8e645411_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_95cb8e645411_16 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_95cb8e645411_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_95cb8e645411_16 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_60c97001bf12_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_60c97001bf12_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_60c97001bf12_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_60c97001bf12_2]
example : areaMatch_60c97001bf12_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_60c97001bf12_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_60c97001bf12_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_60c97001bf12_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_312269b9ddcc_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_312269b9ddcc_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_312269b9ddcc_4 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_312269b9ddcc_4]
example : areaMatch_312269b9ddcc_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_312269b9ddcc_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_312269b9ddcc_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_312269b9ddcc_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
