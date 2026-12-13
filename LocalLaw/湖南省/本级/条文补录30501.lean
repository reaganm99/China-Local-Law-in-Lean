import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十二条（节选）　按有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_4067b4996b07_12 : List String := ["法律", "法规"]
def sourceMatch_4067b4996b07_12 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_4067b4996b07_12 ∧ relation = "按有关的规定执行")
theorem rule_4067b4996b07_12 (m v p : Bool) (c r : String) :
    sourceMatch_4067b4996b07_12 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4067b4996b07_12 ∧ r = "按有关的规定执行" := by
  simp [sourceMatch_4067b4996b07_12]
example : sourceMatch_4067b4996b07_12 true true true "法律" "按有关的规定执行" = true := by decide
example : sourceMatch_4067b4996b07_12 true true true "法规" "按有关的规定执行" = true := by decide
example : sourceMatch_4067b4996b07_12 true true true "内部工作报告" "按有关的规定执行" = false := by decide
example : sourceMatch_4067b4996b07_12 true true false "法律" "按有关的规定执行" = false := by decide
example : sourceMatch_4067b4996b07_12 true false true "法规" "按有关的规定执行" = false := by decide
example : sourceMatch_4067b4996b07_12 true true true "法律" "其他衔接事项" = false := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十九条（节选）　法律、法规规定的其他条件
兜底项列明的依据及事项类型
-/
def sourceTypes_21f949f58c39_19 : List String := ["法律", "法规"]
def sourceMatch_21f949f58c39_19 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_21f949f58c39_19 ∧ relation = "规定的其他条件")
theorem rule_21f949f58c39_19 (m v p : Bool) (c r : String) :
    sourceMatch_21f949f58c39_19 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_21f949f58c39_19 ∧ r = "规定的其他条件" := by
  simp [sourceMatch_21f949f58c39_19]
example : sourceMatch_21f949f58c39_19 true true true "法律" "规定的其他条件" = true := by decide
example : sourceMatch_21f949f58c39_19 true true true "法规" "规定的其他条件" = true := by decide
example : sourceMatch_21f949f58c39_19 true true true "内部工作报告" "规定的其他条件" = false := by decide
example : sourceMatch_21f949f58c39_19 true true false "法律" "规定的其他条件" = false := by decide
example : sourceMatch_21f949f58c39_19 true false true "法规" "规定的其他条件" = false := by decide
example : sourceMatch_21f949f58c39_19 true true true "法律" "其他衔接事项" = false := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十条（节选）　法律、法规规定的其他有关资料
兜底项列明的依据及事项类型
-/
def sourceTypes_21f949f58c39_20 : List String := ["法律", "法规"]
def sourceMatch_21f949f58c39_20 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_21f949f58c39_20 ∧ relation = "规定的其他有关资料")
theorem rule_21f949f58c39_20 (m v p : Bool) (c r : String) :
    sourceMatch_21f949f58c39_20 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_21f949f58c39_20 ∧ r = "规定的其他有关资料" := by
  simp [sourceMatch_21f949f58c39_20]
example : sourceMatch_21f949f58c39_20 true true true "法律" "规定的其他有关资料" = true := by decide
example : sourceMatch_21f949f58c39_20 true true true "法规" "规定的其他有关资料" = true := by decide
example : sourceMatch_21f949f58c39_20 true true true "内部工作报告" "规定的其他有关资料" = false := by decide
example : sourceMatch_21f949f58c39_20 true true false "法律" "规定的其他有关资料" = false := by decide
example : sourceMatch_21f949f58c39_20 true false true "法规" "规定的其他有关资料" = false := by decide
example : sourceMatch_21f949f58c39_20 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
