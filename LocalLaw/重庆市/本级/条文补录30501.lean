import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十八条（节选）　按有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_5bd4a108cdc1_48 : List String := ["法律", "法规"]
def sourceMatch_5bd4a108cdc1_48 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_5bd4a108cdc1_48 ∧ relation = "按有关的规定执行")
theorem rule_5bd4a108cdc1_48 (m v p : Bool) (c r : String) :
    sourceMatch_5bd4a108cdc1_48 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_5bd4a108cdc1_48 ∧ r = "按有关的规定执行" := by
  simp [sourceMatch_5bd4a108cdc1_48]
example : sourceMatch_5bd4a108cdc1_48 true true true "法律" "按有关的规定执行" = true := by decide
example : sourceMatch_5bd4a108cdc1_48 true true true "法规" "按有关的规定执行" = true := by decide
example : sourceMatch_5bd4a108cdc1_48 true true true "内部工作报告" "按有关的规定执行" = false := by decide
example : sourceMatch_5bd4a108cdc1_48 true true false "法律" "按有关的规定执行" = false := by decide
example : sourceMatch_5bd4a108cdc1_48 true false true "法规" "按有关的规定执行" = false := by decide
example : sourceMatch_5bd4a108cdc1_48 true true true "法律" "其他衔接事项" = false := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十一条（节选）　法律、法规禁止的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_48c03fe9e630_11 : List String := ["法律", "法规"]
def sourceMatch_48c03fe9e630_11 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_48c03fe9e630_11 ∧ relation = "禁止的其他情形")
theorem rule_48c03fe9e630_11 (m v p : Bool) (c r : String) :
    sourceMatch_48c03fe9e630_11 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_48c03fe9e630_11 ∧ r = "禁止的其他情形" := by
  simp [sourceMatch_48c03fe9e630_11]
example : sourceMatch_48c03fe9e630_11 true true true "法律" "禁止的其他情形" = true := by decide
example : sourceMatch_48c03fe9e630_11 true true true "法规" "禁止的其他情形" = true := by decide
example : sourceMatch_48c03fe9e630_11 true true true "内部工作报告" "禁止的其他情形" = false := by decide
example : sourceMatch_48c03fe9e630_11 true true false "法律" "禁止的其他情形" = false := by decide
example : sourceMatch_48c03fe9e630_11 true false true "法规" "禁止的其他情形" = false := by decide
example : sourceMatch_48c03fe9e630_11 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
