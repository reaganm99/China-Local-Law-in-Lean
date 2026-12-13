import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十八条（节选）　依照法律法规的有关规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_45366ff3a45e_18 : List String := ["法律", "法规"]
def sourceMatch_45366ff3a45e_18 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_45366ff3a45e_18 ∧ relation = "依照的有关规定执行")
theorem rule_45366ff3a45e_18 (m v p : Bool) (c r : String) :
    sourceMatch_45366ff3a45e_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_45366ff3a45e_18 ∧ r = "依照的有关规定执行" := by
  simp [sourceMatch_45366ff3a45e_18]
example : sourceMatch_45366ff3a45e_18 true true true "法律" "依照的有关规定执行" = true := by decide
example : sourceMatch_45366ff3a45e_18 true true true "法规" "依照的有关规定执行" = true := by decide
example : sourceMatch_45366ff3a45e_18 true true true "内部工作报告" "依照的有关规定执行" = false := by decide
example : sourceMatch_45366ff3a45e_18 true true false "法律" "依照的有关规定执行" = false := by decide
example : sourceMatch_45366ff3a45e_18 true false true "法规" "依照的有关规定执行" = false := by decide
example : sourceMatch_45366ff3a45e_18 true true true "法律" "其他衔接事项" = false := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十六条（节选）　法律、法规禁止的其他活动
兜底项列明的依据及事项类型
-/
def sourceTypes_3652e865cf0c_16 : List String := ["法律", "法规"]
def sourceMatch_3652e865cf0c_16 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_3652e865cf0c_16 ∧ relation = "禁止的其他活动")
theorem rule_3652e865cf0c_16 (m v p : Bool) (c r : String) :
    sourceMatch_3652e865cf0c_16 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_3652e865cf0c_16 ∧ r = "禁止的其他活动" := by
  simp [sourceMatch_3652e865cf0c_16]
example : sourceMatch_3652e865cf0c_16 true true true "法律" "禁止的其他活动" = true := by decide
example : sourceMatch_3652e865cf0c_16 true true true "法规" "禁止的其他活动" = true := by decide
example : sourceMatch_3652e865cf0c_16 true true true "内部工作报告" "禁止的其他活动" = false := by decide
example : sourceMatch_3652e865cf0c_16 true true false "法律" "禁止的其他活动" = false := by decide
example : sourceMatch_3652e865cf0c_16 true false true "法规" "禁止的其他活动" = false := by decide
example : sourceMatch_3652e865cf0c_16 true true true "法律" "其他衔接事项" = false := by decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二十一条（节选）　依照相关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_1e1f4e18ed9e_21 : List String := ["法律", "法规"]
def sourceMatch_1e1f4e18ed9e_21 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_1e1f4e18ed9e_21 ∧ relation = "依照相关的规定")
theorem rule_1e1f4e18ed9e_21 (m v p : Bool) (c r : String) :
    sourceMatch_1e1f4e18ed9e_21 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1e1f4e18ed9e_21 ∧ r = "依照相关的规定" := by
  simp [sourceMatch_1e1f4e18ed9e_21]
example : sourceMatch_1e1f4e18ed9e_21 true true true "法律" "依照相关的规定" = true := by decide
example : sourceMatch_1e1f4e18ed9e_21 true true true "法规" "依照相关的规定" = true := by decide
example : sourceMatch_1e1f4e18ed9e_21 true true true "内部工作报告" "依照相关的规定" = false := by decide
example : sourceMatch_1e1f4e18ed9e_21 true true false "法律" "依照相关的规定" = false := by decide
example : sourceMatch_1e1f4e18ed9e_21 true false true "法规" "依照相关的规定" = false := by decide
example : sourceMatch_1e1f4e18ed9e_21 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
