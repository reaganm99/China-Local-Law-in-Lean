import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十四条（节选）　法律、法规规定的其他义务
兜底项列明的依据及事项类型
-/
def sourceTypes_c565314c7ae0_44 : List String := ["法律", "法规"]
def sourceMatch_c565314c7ae0_44 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_c565314c7ae0_44 ∧ relation = "规定的其他义务")
theorem rule_c565314c7ae0_44 (m v p : Bool) (c r : String) :
    sourceMatch_c565314c7ae0_44 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c565314c7ae0_44 ∧ r = "规定的其他义务" := by
  simp [sourceMatch_c565314c7ae0_44]
example : sourceMatch_c565314c7ae0_44 true true true "法律" "规定的其他义务" = true := by decide
example : sourceMatch_c565314c7ae0_44 true true true "法规" "规定的其他义务" = true := by decide
example : sourceMatch_c565314c7ae0_44 true true true "内部工作报告" "规定的其他义务" = false := by decide
example : sourceMatch_c565314c7ae0_44 true true false "法律" "规定的其他义务" = false := by decide
example : sourceMatch_c565314c7ae0_44 true false true "法规" "规定的其他义务" = false := by decide
example : sourceMatch_c565314c7ae0_44 true true true "法律" "其他衔接事项" = false := by decide

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十八条（节选）　符合有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ff32757226c4_28 : List String := ["法律", "法规"]
def sourceMatch_ff32757226c4_28 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ff32757226c4_28 ∧ relation = "符合有关的规定")
theorem rule_ff32757226c4_28 (m v p : Bool) (c r : String) :
    sourceMatch_ff32757226c4_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ff32757226c4_28 ∧ r = "符合有关的规定" := by
  simp [sourceMatch_ff32757226c4_28]
example : sourceMatch_ff32757226c4_28 true true true "法律" "符合有关的规定" = true := by decide
example : sourceMatch_ff32757226c4_28 true true true "法规" "符合有关的规定" = true := by decide
example : sourceMatch_ff32757226c4_28 true true true "内部工作报告" "符合有关的规定" = false := by decide
example : sourceMatch_ff32757226c4_28 true true false "法律" "符合有关的规定" = false := by decide
example : sourceMatch_ff32757226c4_28 true false true "法规" "符合有关的规定" = false := by decide
example : sourceMatch_ff32757226c4_28 true true true "法律" "其他衔接事项" = false := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第五十三条（节选）　依照有关法律法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_bcd8c72adc58_53 : List String := ["法律", "法规"]
def sourceMatch_bcd8c72adc58_53 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_bcd8c72adc58_53 ∧ relation = "依照有关执行")
theorem rule_bcd8c72adc58_53 (m v p : Bool) (c r : String) :
    sourceMatch_bcd8c72adc58_53 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_bcd8c72adc58_53 ∧ r = "依照有关执行" := by
  simp [sourceMatch_bcd8c72adc58_53]
example : sourceMatch_bcd8c72adc58_53 true true true "法律" "依照有关执行" = true := by decide
example : sourceMatch_bcd8c72adc58_53 true true true "法规" "依照有关执行" = true := by decide
example : sourceMatch_bcd8c72adc58_53 true true true "内部工作报告" "依照有关执行" = false := by decide
example : sourceMatch_bcd8c72adc58_53 true true false "法律" "依照有关执行" = false := by decide
example : sourceMatch_bcd8c72adc58_53 true false true "法规" "依照有关执行" = false := by decide
example : sourceMatch_bcd8c72adc58_53 true true true "法律" "其他衔接事项" = false := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十三条（节选）　法律法规规定的其他支出
兜底项列明的依据及事项类型
-/
def sourceTypes_9964549933cd_13 : List String := ["法律", "法规"]
def sourceMatch_9964549933cd_13 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_9964549933cd_13 ∧ relation = "规定的其他支出")
theorem rule_9964549933cd_13 (m v p : Bool) (c r : String) :
    sourceMatch_9964549933cd_13 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_9964549933cd_13 ∧ r = "规定的其他支出" := by
  simp [sourceMatch_9964549933cd_13]
example : sourceMatch_9964549933cd_13 true true true "法律" "规定的其他支出" = true := by decide
example : sourceMatch_9964549933cd_13 true true true "法规" "规定的其他支出" = true := by decide
example : sourceMatch_9964549933cd_13 true true true "内部工作报告" "规定的其他支出" = false := by decide
example : sourceMatch_9964549933cd_13 true true false "法律" "规定的其他支出" = false := by decide
example : sourceMatch_9964549933cd_13 true false true "法规" "规定的其他支出" = false := by decide
example : sourceMatch_9964549933cd_13 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
