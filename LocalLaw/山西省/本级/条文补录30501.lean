import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第四十五条（节选）　依照国家有关法律、行政法规规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_9b896986ddf7_45 : List String := ["法律", "行政法规"]
def sourceMatch_9b896986ddf7_45 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_9b896986ddf7_45 ∧ relation = "依照国家有关规定执行")
theorem rule_9b896986ddf7_45 (m v p : Bool) (c r : String) :
    sourceMatch_9b896986ddf7_45 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_9b896986ddf7_45 ∧ r = "依照国家有关规定执行" := by
  simp [sourceMatch_9b896986ddf7_45]
example : sourceMatch_9b896986ddf7_45 true true true "法律" "依照国家有关规定执行" = true := by decide
example : sourceMatch_9b896986ddf7_45 true true true "行政法规" "依照国家有关规定执行" = true := by decide
example : sourceMatch_9b896986ddf7_45 true true true "内部工作报告" "依照国家有关规定执行" = false := by decide
example : sourceMatch_9b896986ddf7_45 true true false "法律" "依照国家有关规定执行" = false := by decide
example : sourceMatch_9b896986ddf7_45 true false true "行政法规" "依照国家有关规定执行" = false := by decide
example : sourceMatch_9b896986ddf7_45 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
