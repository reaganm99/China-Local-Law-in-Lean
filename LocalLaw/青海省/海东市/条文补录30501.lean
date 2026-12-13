import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第十七条（节选）　按照有关法律、法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_872408d1a3ee_17 : List String := ["法律", "法规"]
def sourceMatch_872408d1a3ee_17 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_872408d1a3ee_17 ∧ relation = "按照有关执行")
theorem rule_872408d1a3ee_17 (m v p : Bool) (c r : String) :
    sourceMatch_872408d1a3ee_17 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_872408d1a3ee_17 ∧ r = "按照有关执行" := by
  simp [sourceMatch_872408d1a3ee_17]
example : sourceMatch_872408d1a3ee_17 true true true "法律" "按照有关执行" = true := by decide
example : sourceMatch_872408d1a3ee_17 true true true "法规" "按照有关执行" = true := by decide
example : sourceMatch_872408d1a3ee_17 true true true "内部工作报告" "按照有关执行" = false := by decide
example : sourceMatch_872408d1a3ee_17 true true false "法律" "按照有关执行" = false := by decide
example : sourceMatch_872408d1a3ee_17 true false true "法规" "按照有关执行" = false := by decide
example : sourceMatch_872408d1a3ee_17 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
