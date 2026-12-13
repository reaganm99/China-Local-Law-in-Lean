import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第十五条（节选）　法律法规规定的其他餐饮服务提供者
兜底项列明的依据及事项类型
-/
def sourceTypes_b074ccfd5f01_15 : List String := ["法律", "法规"]
def sourceMatch_b074ccfd5f01_15 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_b074ccfd5f01_15 ∧ relation = "规定的其他餐饮服务提供者")
theorem rule_b074ccfd5f01_15 (m v p : Bool) (c r : String) :
    sourceMatch_b074ccfd5f01_15 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b074ccfd5f01_15 ∧ r = "规定的其他餐饮服务提供者" := by
  simp [sourceMatch_b074ccfd5f01_15]
example : sourceMatch_b074ccfd5f01_15 true true true "法律" "规定的其他餐饮服务提供者" = true := by decide
example : sourceMatch_b074ccfd5f01_15 true true true "法规" "规定的其他餐饮服务提供者" = true := by decide
example : sourceMatch_b074ccfd5f01_15 true true true "内部工作报告" "规定的其他餐饮服务提供者" = false := by decide
example : sourceMatch_b074ccfd5f01_15 true true false "法律" "规定的其他餐饮服务提供者" = false := by decide
example : sourceMatch_b074ccfd5f01_15 true false true "法规" "规定的其他餐饮服务提供者" = false := by decide
example : sourceMatch_b074ccfd5f01_15 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
