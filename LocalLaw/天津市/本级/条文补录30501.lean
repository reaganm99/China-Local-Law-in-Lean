import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十九条（节选）　法律、行政法规规定的其他惩戒措施
兜底项列明的依据及事项类型
-/
def sourceTypes_3f085cebdfae_29 : List String := ["法律", "行政法规"]
def sourceMatch_3f085cebdfae_29 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_3f085cebdfae_29 ∧ relation = "规定的其他惩戒措施")
theorem rule_3f085cebdfae_29 (m v p : Bool) (c r : String) :
    sourceMatch_3f085cebdfae_29 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_3f085cebdfae_29 ∧ r = "规定的其他惩戒措施" := by
  simp [sourceMatch_3f085cebdfae_29]
example : sourceMatch_3f085cebdfae_29 true true true "法律" "规定的其他惩戒措施" = true := by decide
example : sourceMatch_3f085cebdfae_29 true true true "行政法规" "规定的其他惩戒措施" = true := by decide
example : sourceMatch_3f085cebdfae_29 true true true "内部工作报告" "规定的其他惩戒措施" = false := by decide
example : sourceMatch_3f085cebdfae_29 true true false "法律" "规定的其他惩戒措施" = false := by decide
example : sourceMatch_3f085cebdfae_29 true false true "行政法规" "规定的其他惩戒措施" = false := by decide
example : sourceMatch_3f085cebdfae_29 true true true "法律" "其他衔接事项" = false := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第二十三条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_c1d7edb43805_23 : List String := ["法律", "法规"]
def sourceMatch_c1d7edb43805_23 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_c1d7edb43805_23 ∧ relation = "规定的其他职责")
theorem rule_c1d7edb43805_23 (m v p : Bool) (c r : String) :
    sourceMatch_c1d7edb43805_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c1d7edb43805_23 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_c1d7edb43805_23]
example : sourceMatch_c1d7edb43805_23 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_c1d7edb43805_23 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_c1d7edb43805_23 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_c1d7edb43805_23 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_c1d7edb43805_23 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_c1d7edb43805_23 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
