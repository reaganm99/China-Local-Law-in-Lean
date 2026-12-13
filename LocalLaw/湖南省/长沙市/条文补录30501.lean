import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第三十四条（节选）　法律、法规规定的其他安全运营职责
兜底项列明的依据及事项类型
-/
def sourceTypes_22e2bec29548_34 : List String := ["法律", "法规"]
def sourceMatch_22e2bec29548_34 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_22e2bec29548_34 ∧ relation = "规定的其他安全运营职责")
theorem rule_22e2bec29548_34 (m v p : Bool) (c r : String) :
    sourceMatch_22e2bec29548_34 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_22e2bec29548_34 ∧ r = "规定的其他安全运营职责" := by
  simp [sourceMatch_22e2bec29548_34]
example : sourceMatch_22e2bec29548_34 true true true "法律" "规定的其他安全运营职责" = true := by decide
example : sourceMatch_22e2bec29548_34 true true true "法规" "规定的其他安全运营职责" = true := by decide
example : sourceMatch_22e2bec29548_34 true true true "内部工作报告" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_22e2bec29548_34 true true false "法律" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_22e2bec29548_34 true false true "法规" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_22e2bec29548_34 true true true "法律" "其他衔接事项" = false := by decide

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十七条（节选）　法律、法规规定的其他影响轨道交通安全运营的行为
兜底项列明的依据及事项类型
-/
def sourceTypes_22e2bec29548_47 : List String := ["法律", "法规"]
def sourceMatch_22e2bec29548_47 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_22e2bec29548_47 ∧ relation = "规定的其他影响轨道交通安全运营的行为")
theorem rule_22e2bec29548_47 (m v p : Bool) (c r : String) :
    sourceMatch_22e2bec29548_47 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_22e2bec29548_47 ∧ r = "规定的其他影响轨道交通安全运营的行为" := by
  simp [sourceMatch_22e2bec29548_47]
example : sourceMatch_22e2bec29548_47 true true true "法律" "规定的其他影响轨道交通安全运营的行为" = true := by decide
example : sourceMatch_22e2bec29548_47 true true true "法规" "规定的其他影响轨道交通安全运营的行为" = true := by decide
example : sourceMatch_22e2bec29548_47 true true true "内部工作报告" "规定的其他影响轨道交通安全运营的行为" = false := by decide
example : sourceMatch_22e2bec29548_47 true true false "法律" "规定的其他影响轨道交通安全运营的行为" = false := by decide
example : sourceMatch_22e2bec29548_47 true false true "法规" "规定的其他影响轨道交通安全运营的行为" = false := by decide
example : sourceMatch_22e2bec29548_47 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
