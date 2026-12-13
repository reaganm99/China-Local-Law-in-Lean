import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十四条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_d3bbc6e4d1fc_24 : List String := ["法律", "法规"]
def sourceMatch_d3bbc6e4d1fc_24 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_d3bbc6e4d1fc_24 ∧ relation = "同一事项另有规定")
theorem rule_d3bbc6e4d1fc_24 (m v p : Bool) (c r : String) :
    sourceMatch_d3bbc6e4d1fc_24 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d3bbc6e4d1fc_24 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_d3bbc6e4d1fc_24]
example : sourceMatch_d3bbc6e4d1fc_24 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_d3bbc6e4d1fc_24 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_d3bbc6e4d1fc_24 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_d3bbc6e4d1fc_24 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_d3bbc6e4d1fc_24 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_d3bbc6e4d1fc_24 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
