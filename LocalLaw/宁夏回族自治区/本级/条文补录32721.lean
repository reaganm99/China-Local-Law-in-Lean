import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十三条（节选）　法律、法规禁止的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_19da1a6ddcf5_33 : List String := ["法律", "法规"]
def sourceMatch_19da1a6ddcf5_33 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_19da1a6ddcf5_33 ∧ relation = "禁止的其他行为")
theorem rule_19da1a6ddcf5_33 (m v p : Bool) (c r : String) :
    sourceMatch_19da1a6ddcf5_33 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_19da1a6ddcf5_33 ∧ r = "禁止的其他行为" := by
  simp [sourceMatch_19da1a6ddcf5_33]
example : sourceMatch_19da1a6ddcf5_33 true true true "法律" "禁止的其他行为" = true := by decide
example : sourceMatch_19da1a6ddcf5_33 true true true "法规" "禁止的其他行为" = true := by decide
example : sourceMatch_19da1a6ddcf5_33 true true true "内部工作报告" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_33 true true false "法律" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_33 true false true "法规" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_33 true true true "法律" "其他衔接事项" = false := by decide

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第三十四条（节选）　法律、法规禁止的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_19da1a6ddcf5_34 : List String := ["法律", "法规"]
def sourceMatch_19da1a6ddcf5_34 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_19da1a6ddcf5_34 ∧ relation = "禁止的其他行为")
theorem rule_19da1a6ddcf5_34 (m v p : Bool) (c r : String) :
    sourceMatch_19da1a6ddcf5_34 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_19da1a6ddcf5_34 ∧ r = "禁止的其他行为" := by
  simp [sourceMatch_19da1a6ddcf5_34]
example : sourceMatch_19da1a6ddcf5_34 true true true "法律" "禁止的其他行为" = true := by decide
example : sourceMatch_19da1a6ddcf5_34 true true true "法规" "禁止的其他行为" = true := by decide
example : sourceMatch_19da1a6ddcf5_34 true true true "内部工作报告" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_34 true true false "法律" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_34 true false true "法规" "禁止的其他行为" = false := by decide
example : sourceMatch_19da1a6ddcf5_34 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
