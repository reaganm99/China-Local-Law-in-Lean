import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第一条（节选）　根据有关法律法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_f9c3cbbd5bd4_1 : List String := ["法律", "法规"]
def sourceMatch_f9c3cbbd5bd4_1 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_f9c3cbbd5bd4_1 ∧ relation = "根据有关")
theorem rule_f9c3cbbd5bd4_1 (m v p : Bool) (c r : String) :
    sourceMatch_f9c3cbbd5bd4_1 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f9c3cbbd5bd4_1 ∧ r = "根据有关" := by
  simp [sourceMatch_f9c3cbbd5bd4_1]
example : sourceMatch_f9c3cbbd5bd4_1 true true true "法律" "根据有关" = true := by decide
example : sourceMatch_f9c3cbbd5bd4_1 true true true "法规" "根据有关" = true := by decide
example : sourceMatch_f9c3cbbd5bd4_1 true true true "内部工作报告" "根据有关" = false := by decide
example : sourceMatch_f9c3cbbd5bd4_1 true true false "法律" "根据有关" = false := by decide
example : sourceMatch_f9c3cbbd5bd4_1 true false true "法规" "根据有关" = false := by decide
example : sourceMatch_f9c3cbbd5bd4_1 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
