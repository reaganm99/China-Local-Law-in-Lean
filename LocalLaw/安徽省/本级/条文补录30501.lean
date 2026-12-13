import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十五条（节选）　法律、法规规定的其他方式
兜底项列明的依据及事项类型
-/
def sourceTypes_797aea3f5e44_65 : List String := ["法律", "法规"]
def sourceMatch_797aea3f5e44_65 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_797aea3f5e44_65 ∧ relation = "规定的其他方式")
theorem rule_797aea3f5e44_65 (m v p : Bool) (c r : String) :
    sourceMatch_797aea3f5e44_65 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_797aea3f5e44_65 ∧ r = "规定的其他方式" := by
  simp [sourceMatch_797aea3f5e44_65]
example : sourceMatch_797aea3f5e44_65 true true true "法律" "规定的其他方式" = true := by decide
example : sourceMatch_797aea3f5e44_65 true true true "法规" "规定的其他方式" = true := by decide
example : sourceMatch_797aea3f5e44_65 true true true "内部工作报告" "规定的其他方式" = false := by decide
example : sourceMatch_797aea3f5e44_65 true true false "法律" "规定的其他方式" = false := by decide
example : sourceMatch_797aea3f5e44_65 true false true "法规" "规定的其他方式" = false := by decide
example : sourceMatch_797aea3f5e44_65 true true true "法律" "其他衔接事项" = false := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十三条（节选）　法律、法规规定的其他妨碍安全驾驶的行为
兜底项列明的依据及事项类型
-/
def sourceTypes_8b0b2a698710_23 : List String := ["法律", "法规"]
def sourceMatch_8b0b2a698710_23 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_8b0b2a698710_23 ∧ relation = "规定的其他妨碍安全驾驶的行为")
theorem rule_8b0b2a698710_23 (m v p : Bool) (c r : String) :
    sourceMatch_8b0b2a698710_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_8b0b2a698710_23 ∧ r = "规定的其他妨碍安全驾驶的行为" := by
  simp [sourceMatch_8b0b2a698710_23]
example : sourceMatch_8b0b2a698710_23 true true true "法律" "规定的其他妨碍安全驾驶的行为" = true := by decide
example : sourceMatch_8b0b2a698710_23 true true true "法规" "规定的其他妨碍安全驾驶的行为" = true := by decide
example : sourceMatch_8b0b2a698710_23 true true true "内部工作报告" "规定的其他妨碍安全驾驶的行为" = false := by decide
example : sourceMatch_8b0b2a698710_23 true true false "法律" "规定的其他妨碍安全驾驶的行为" = false := by decide
example : sourceMatch_8b0b2a698710_23 true false true "法规" "规定的其他妨碍安全驾驶的行为" = false := by decide
example : sourceMatch_8b0b2a698710_23 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
