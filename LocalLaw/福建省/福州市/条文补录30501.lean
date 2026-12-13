import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第二十八条（节选）　法律、法规规定的其他须经批准的活动
兜底项列明的依据及事项类型
-/
def sourceTypes_f0449ff03fe0_28 : List String := ["法律", "法规"]
def sourceMatch_f0449ff03fe0_28 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_f0449ff03fe0_28 ∧ relation = "规定的其他须经批准的活动")
theorem rule_f0449ff03fe0_28 (m v p : Bool) (c r : String) :
    sourceMatch_f0449ff03fe0_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f0449ff03fe0_28 ∧ r = "规定的其他须经批准的活动" := by
  simp [sourceMatch_f0449ff03fe0_28]
example : sourceMatch_f0449ff03fe0_28 true true true "法律" "规定的其他须经批准的活动" = true := by decide
example : sourceMatch_f0449ff03fe0_28 true true true "法规" "规定的其他须经批准的活动" = true := by decide
example : sourceMatch_f0449ff03fe0_28 true true true "内部工作报告" "规定的其他须经批准的活动" = false := by decide
example : sourceMatch_f0449ff03fe0_28 true true false "法律" "规定的其他须经批准的活动" = false := by decide
example : sourceMatch_f0449ff03fe0_28 true false true "法规" "规定的其他须经批准的活动" = false := by decide
example : sourceMatch_f0449ff03fe0_28 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
