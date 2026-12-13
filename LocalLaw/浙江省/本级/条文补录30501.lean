import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第十八条（节选）　法律、法规规定的其他单位
兜底项列明的依据及事项类型
-/
def sourceTypes_309bb9be6370_18 : List String := ["法律", "法规"]
def sourceMatch_309bb9be6370_18 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_309bb9be6370_18 ∧ relation = "规定的其他单位")
theorem rule_309bb9be6370_18 (m v p : Bool) (c r : String) :
    sourceMatch_309bb9be6370_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_309bb9be6370_18 ∧ r = "规定的其他单位" := by
  simp [sourceMatch_309bb9be6370_18]
example : sourceMatch_309bb9be6370_18 true true true "法律" "规定的其他单位" = true := by decide
example : sourceMatch_309bb9be6370_18 true true true "法规" "规定的其他单位" = true := by decide
example : sourceMatch_309bb9be6370_18 true true true "内部工作报告" "规定的其他单位" = false := by decide
example : sourceMatch_309bb9be6370_18 true true false "法律" "规定的其他单位" = false := by decide
example : sourceMatch_309bb9be6370_18 true false true "法规" "规定的其他单位" = false := by decide
example : sourceMatch_309bb9be6370_18 true true true "法律" "其他衔接事项" = false := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十八条（节选）　依照有关法律、法规规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_2f965052cd82_68 : List String := ["法律", "法规"]
def sourceMatch_2f965052cd82_68 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_2f965052cd82_68 ∧ relation = "依照有关规定执行")
theorem rule_2f965052cd82_68 (m v p : Bool) (c r : String) :
    sourceMatch_2f965052cd82_68 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2f965052cd82_68 ∧ r = "依照有关规定执行" := by
  simp [sourceMatch_2f965052cd82_68]
example : sourceMatch_2f965052cd82_68 true true true "法律" "依照有关规定执行" = true := by decide
example : sourceMatch_2f965052cd82_68 true true true "法规" "依照有关规定执行" = true := by decide
example : sourceMatch_2f965052cd82_68 true true true "内部工作报告" "依照有关规定执行" = false := by decide
example : sourceMatch_2f965052cd82_68 true true false "法律" "依照有关规定执行" = false := by decide
example : sourceMatch_2f965052cd82_68 true false true "法规" "依照有关规定执行" = false := by decide
example : sourceMatch_2f965052cd82_68 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
