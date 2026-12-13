import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十二条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_2e2051e25932_22 : List String := ["法律", "行政法规"]
def sourceMatch_2e2051e25932_22 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_2e2051e25932_22 ∧ relation = "同一事项另有规定")
theorem rule_2e2051e25932_22 (m v p : Bool) (c r : String) :
    sourceMatch_2e2051e25932_22 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2e2051e25932_22 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_2e2051e25932_22]
example : sourceMatch_2e2051e25932_22 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_2e2051e25932_22 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_2e2051e25932_22 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_2e2051e25932_22 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_2e2051e25932_22 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_2e2051e25932_22 true true true "法律" "其他衔接事项" = false := by decide

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十七条（节选）　符合法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_d4fabcc0b2f3_67 : List String := ["法律", "法规"]
def sourceMatch_d4fabcc0b2f3_67 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_d4fabcc0b2f3_67 ∧ relation = "符合规定")
theorem rule_d4fabcc0b2f3_67 (m v p : Bool) (c r : String) :
    sourceMatch_d4fabcc0b2f3_67 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d4fabcc0b2f3_67 ∧ r = "符合规定" := by
  simp [sourceMatch_d4fabcc0b2f3_67]
example : sourceMatch_d4fabcc0b2f3_67 true true true "法律" "符合规定" = true := by decide
example : sourceMatch_d4fabcc0b2f3_67 true true true "法规" "符合规定" = true := by decide
example : sourceMatch_d4fabcc0b2f3_67 true true true "内部工作报告" "符合规定" = false := by decide
example : sourceMatch_d4fabcc0b2f3_67 true true false "法律" "符合规定" = false := by decide
example : sourceMatch_d4fabcc0b2f3_67 true false true "法规" "符合规定" = false := by decide
example : sourceMatch_d4fabcc0b2f3_67 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
