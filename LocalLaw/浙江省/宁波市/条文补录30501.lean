import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二十三条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_12f93dcd5b03_23 : List String := ["法律", "法规"]
def sourceMatch_12f93dcd5b03_23 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_12f93dcd5b03_23 ∧ relation = "同一事项另有规定")
theorem rule_12f93dcd5b03_23 (m v p : Bool) (c r : String) :
    sourceMatch_12f93dcd5b03_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_12f93dcd5b03_23 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_12f93dcd5b03_23]
example : sourceMatch_12f93dcd5b03_23 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_12f93dcd5b03_23 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_12f93dcd5b03_23 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_12f93dcd5b03_23 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_12f93dcd5b03_23 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_12f93dcd5b03_23 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十三条（节选）　依照有关法律、法规的规定办理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_1c9aab94460e_43 : List String := ["法律", "法规"]
def sourceMatch_1c9aab94460e_43 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_1c9aab94460e_43 ∧ relation = "依照有关的规定办理")
theorem rule_1c9aab94460e_43 (m v p : Bool) (c r : String) :
    sourceMatch_1c9aab94460e_43 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1c9aab94460e_43 ∧ r = "依照有关的规定办理" := by
  simp [sourceMatch_1c9aab94460e_43]
example : sourceMatch_1c9aab94460e_43 true true true "法律" "依照有关的规定办理" = true := by decide
example : sourceMatch_1c9aab94460e_43 true true true "法规" "依照有关的规定办理" = true := by decide
example : sourceMatch_1c9aab94460e_43 true true true "内部工作报告" "依照有关的规定办理" = false := by decide
example : sourceMatch_1c9aab94460e_43 true true false "法律" "依照有关的规定办理" = false := by decide
example : sourceMatch_1c9aab94460e_43 true false true "法规" "依照有关的规定办理" = false := by decide
example : sourceMatch_1c9aab94460e_43 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_8699ace607c4_20 : List String := ["法律", "法规"]
def sourceMatch_8699ace607c4_20 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_8699ace607c4_20 ∧ relation = "规定的其他措施")
theorem rule_8699ace607c4_20 (m v p : Bool) (c r : String) :
    sourceMatch_8699ace607c4_20 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_8699ace607c4_20 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_8699ace607c4_20]
example : sourceMatch_8699ace607c4_20 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_8699ace607c4_20 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_8699ace607c4_20 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_8699ace607c4_20 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_8699ace607c4_20 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_8699ace607c4_20 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十六条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_a390109c28f6_16 : List String := ["法律", "行政法规"]
def sourceMatch_a390109c28f6_16 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_a390109c28f6_16 ∧ relation = "同一事项另有规定")
theorem rule_a390109c28f6_16 (m v p : Bool) (c r : String) :
    sourceMatch_a390109c28f6_16 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_a390109c28f6_16 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_a390109c28f6_16]
example : sourceMatch_a390109c28f6_16 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_a390109c28f6_16 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_a390109c28f6_16 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_a390109c28f6_16 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_a390109c28f6_16 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_a390109c28f6_16 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第三十一条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_434b2668630b_31 : List String := ["法律", "法规"]
def sourceMatch_434b2668630b_31 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_434b2668630b_31 ∧ relation = "同一事项另有规定")
theorem rule_434b2668630b_31 (m v p : Bool) (c r : String) :
    sourceMatch_434b2668630b_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_434b2668630b_31 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_434b2668630b_31]
example : sourceMatch_434b2668630b_31 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_434b2668630b_31 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_434b2668630b_31 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_434b2668630b_31 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_434b2668630b_31 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_434b2668630b_31 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
