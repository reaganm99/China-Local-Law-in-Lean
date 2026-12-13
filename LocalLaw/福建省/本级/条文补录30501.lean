import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第三条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_bc1610477d42_3 : List String := ["法律", "法规"]
def sourceMatch_bc1610477d42_3 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_bc1610477d42_3 ∧ relation = "同一事项另有规定")
theorem rule_bc1610477d42_3 (m v p : Bool) (c r : String) :
    sourceMatch_bc1610477d42_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_bc1610477d42_3 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_bc1610477d42_3]
example : sourceMatch_bc1610477d42_3 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_bc1610477d42_3 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_bc1610477d42_3 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_bc1610477d42_3 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_bc1610477d42_3 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_bc1610477d42_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十八条（节选）　法律、法规规定的其他文件资料
兜底项列明的依据及事项类型
-/
def sourceTypes_bd5961d96c6d_18 : List String := ["法律", "法规"]
def sourceMatch_bd5961d96c6d_18 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_bd5961d96c6d_18 ∧ relation = "规定的其他文件资料")
theorem rule_bd5961d96c6d_18 (m v p : Bool) (c r : String) :
    sourceMatch_bd5961d96c6d_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_bd5961d96c6d_18 ∧ r = "规定的其他文件资料" := by
  simp [sourceMatch_bd5961d96c6d_18]
example : sourceMatch_bd5961d96c6d_18 true true true "法律" "规定的其他文件资料" = true := by decide
example : sourceMatch_bd5961d96c6d_18 true true true "法规" "规定的其他文件资料" = true := by decide
example : sourceMatch_bd5961d96c6d_18 true true true "内部工作报告" "规定的其他文件资料" = false := by decide
example : sourceMatch_bd5961d96c6d_18 true true false "法律" "规定的其他文件资料" = false := by decide
example : sourceMatch_bd5961d96c6d_18 true false true "法规" "规定的其他文件资料" = false := by decide
example : sourceMatch_bd5961d96c6d_18 true true true "法律" "其他衔接事项" = false := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_cdf282c000bd_30 : List String := ["法律", "法规"]
def sourceMatch_cdf282c000bd_30 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_cdf282c000bd_30 ∧ relation = "规定的其他措施")
theorem rule_cdf282c000bd_30 (m v p : Bool) (c r : String) :
    sourceMatch_cdf282c000bd_30 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_cdf282c000bd_30 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_cdf282c000bd_30]
example : sourceMatch_cdf282c000bd_30 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_cdf282c000bd_30 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_cdf282c000bd_30 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_cdf282c000bd_30 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_cdf282c000bd_30 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_cdf282c000bd_30 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
