import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第五十四条（节选）　符合法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_e065a9c9c60c_54 : List String := ["法律", "法规"]
def sourceMatch_e065a9c9c60c_54 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_e065a9c9c60c_54 ∧ relation = "符合规定")
theorem rule_e065a9c9c60c_54 (m v p : Bool) (c r : String) :
    sourceMatch_e065a9c9c60c_54 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_e065a9c9c60c_54 ∧ r = "符合规定" := by
  simp [sourceMatch_e065a9c9c60c_54]
example : sourceMatch_e065a9c9c60c_54 true true true "法律" "符合规定" = true := by decide
example : sourceMatch_e065a9c9c60c_54 true true true "法规" "符合规定" = true := by decide
example : sourceMatch_e065a9c9c60c_54 true true true "内部工作报告" "符合规定" = false := by decide
example : sourceMatch_e065a9c9c60c_54 true true false "法律" "符合规定" = false := by decide
example : sourceMatch_e065a9c9c60c_54 true false true "法规" "符合规定" = false := by decide
example : sourceMatch_e065a9c9c60c_54 true true true "法律" "其他衔接事项" = false := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第二十八条（节选）　法律、法规规定的其他义务
兜底项列明的依据及事项类型
-/
def sourceTypes_ee428110763c_28 : List String := ["法律", "法规"]
def sourceMatch_ee428110763c_28 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_ee428110763c_28 ∧ relation = "规定的其他义务")
theorem rule_ee428110763c_28 (m v p : Bool) (c r : String) :
    sourceMatch_ee428110763c_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ee428110763c_28 ∧ r = "规定的其他义务" := by
  simp [sourceMatch_ee428110763c_28]
example : sourceMatch_ee428110763c_28 true true true "法律" "规定的其他义务" = true := by decide
example : sourceMatch_ee428110763c_28 true true true "法规" "规定的其他义务" = true := by decide
example : sourceMatch_ee428110763c_28 true true true "内部工作报告" "规定的其他义务" = false := by decide
example : sourceMatch_ee428110763c_28 true true false "法律" "规定的其他义务" = false := by decide
example : sourceMatch_ee428110763c_28 true false true "法规" "规定的其他义务" = false := by decide
example : sourceMatch_ee428110763c_28 true true true "法律" "其他衔接事项" = false := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第二十三条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_dfc53b17879f_23 : List String := ["法律", "行政法规"]
def sourceMatch_dfc53b17879f_23 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_dfc53b17879f_23 ∧ relation = "同一事项另有规定")
theorem rule_dfc53b17879f_23 (m v p : Bool) (c r : String) :
    sourceMatch_dfc53b17879f_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_dfc53b17879f_23 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_dfc53b17879f_23]
example : sourceMatch_dfc53b17879f_23 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_dfc53b17879f_23 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_dfc53b17879f_23 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_dfc53b17879f_23 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_dfc53b17879f_23 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_dfc53b17879f_23 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
