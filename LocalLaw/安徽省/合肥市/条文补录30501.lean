import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十七条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_c8b59d605363_47 : List String := ["法律", "法规"]
def sourceMatch_c8b59d605363_47 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_c8b59d605363_47 ∧ relation = "同一事项另有规定")
theorem rule_c8b59d605363_47 (m v p : Bool) (c r : String) :
    sourceMatch_c8b59d605363_47 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c8b59d605363_47 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_c8b59d605363_47]
example : sourceMatch_c8b59d605363_47 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_c8b59d605363_47 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_c8b59d605363_47 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_c8b59d605363_47 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_c8b59d605363_47 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_c8b59d605363_47 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
