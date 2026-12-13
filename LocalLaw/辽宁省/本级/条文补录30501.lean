import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第四十条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_a57b32c2d1d4_40 : List String := ["法律", "法规"]
def sourceMatch_a57b32c2d1d4_40 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_a57b32c2d1d4_40 ∧ relation = "规定的其他措施")
theorem rule_a57b32c2d1d4_40 (m v p : Bool) (c r : String) :
    sourceMatch_a57b32c2d1d4_40 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_a57b32c2d1d4_40 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_a57b32c2d1d4_40]
example : sourceMatch_a57b32c2d1d4_40 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_a57b32c2d1d4_40 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_a57b32c2d1d4_40 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_a57b32c2d1d4_40 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_a57b32c2d1d4_40 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_a57b32c2d1d4_40 true true true "法律" "其他衔接事项" = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三条（节选）　根据有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_4b4d8eff6f11_3 : List String := ["法律", "法规"]
def sourceMatch_4b4d8eff6f11_3 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_4b4d8eff6f11_3 ∧ relation = "根据有关的规定")
theorem rule_4b4d8eff6f11_3 (m v p : Bool) (c r : String) :
    sourceMatch_4b4d8eff6f11_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4b4d8eff6f11_3 ∧ r = "根据有关的规定" := by
  simp [sourceMatch_4b4d8eff6f11_3]
example : sourceMatch_4b4d8eff6f11_3 true true true "法律" "根据有关的规定" = true := by decide
example : sourceMatch_4b4d8eff6f11_3 true true true "法规" "根据有关的规定" = true := by decide
example : sourceMatch_4b4d8eff6f11_3 true true true "内部工作报告" "根据有关的规定" = false := by decide
example : sourceMatch_4b4d8eff6f11_3 true true false "法律" "根据有关的规定" = false := by decide
example : sourceMatch_4b4d8eff6f11_3 true false true "法规" "根据有关的规定" = false := by decide
example : sourceMatch_4b4d8eff6f11_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十八条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_28c7987d7db7_18 : List String := ["法律", "法规"]
def sourceMatch_28c7987d7db7_18 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_28c7987d7db7_18 ∧ relation = "同一事项另有规定")
theorem rule_28c7987d7db7_18 (m v p : Bool) (c r : String) :
    sourceMatch_28c7987d7db7_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_28c7987d7db7_18 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_28c7987d7db7_18]
example : sourceMatch_28c7987d7db7_18 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_28c7987d7db7_18 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_28c7987d7db7_18 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_28c7987d7db7_18 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_28c7987d7db7_18 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_28c7987d7db7_18 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
