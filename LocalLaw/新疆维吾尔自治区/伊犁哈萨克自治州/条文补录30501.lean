import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第二十九条（节选）　法律、法规规定的其他禁止行为
兜底项列明的依据及事项类型
-/
def sourceTypes_44a28eeead2a_29 : List String := ["法律", "法规"]
def sourceMatch_44a28eeead2a_29 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_44a28eeead2a_29 ∧ relation = "规定的其他禁止行为")
theorem rule_44a28eeead2a_29 (m v p : Bool) (c r : String) :
    sourceMatch_44a28eeead2a_29 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_44a28eeead2a_29 ∧ r = "规定的其他禁止行为" := by
  simp [sourceMatch_44a28eeead2a_29]
example : sourceMatch_44a28eeead2a_29 true true true "法律" "规定的其他禁止行为" = true := by decide
example : sourceMatch_44a28eeead2a_29 true true true "法规" "规定的其他禁止行为" = true := by decide
example : sourceMatch_44a28eeead2a_29 true true true "内部工作报告" "规定的其他禁止行为" = false := by decide
example : sourceMatch_44a28eeead2a_29 true true false "法律" "规定的其他禁止行为" = false := by decide
example : sourceMatch_44a28eeead2a_29 true false true "法规" "规定的其他禁止行为" = false := by decide
example : sourceMatch_44a28eeead2a_29 true true true "法律" "其他衔接事项" = false := by decide

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十一条（节选）　法律法规规定的其他破坏草原的行为
兜底项列明的依据及事项类型
-/
def sourceTypes_29e59cab8284_11 : List String := ["法律", "法规"]
def sourceMatch_29e59cab8284_11 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_29e59cab8284_11 ∧ relation = "规定的其他破坏草原的行为")
theorem rule_29e59cab8284_11 (m v p : Bool) (c r : String) :
    sourceMatch_29e59cab8284_11 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_29e59cab8284_11 ∧ r = "规定的其他破坏草原的行为" := by
  simp [sourceMatch_29e59cab8284_11]
example : sourceMatch_29e59cab8284_11 true true true "法律" "规定的其他破坏草原的行为" = true := by decide
example : sourceMatch_29e59cab8284_11 true true true "法规" "规定的其他破坏草原的行为" = true := by decide
example : sourceMatch_29e59cab8284_11 true true true "内部工作报告" "规定的其他破坏草原的行为" = false := by decide
example : sourceMatch_29e59cab8284_11 true true false "法律" "规定的其他破坏草原的行为" = false := by decide
example : sourceMatch_29e59cab8284_11 true false true "法规" "规定的其他破坏草原的行为" = false := by decide
example : sourceMatch_29e59cab8284_11 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
