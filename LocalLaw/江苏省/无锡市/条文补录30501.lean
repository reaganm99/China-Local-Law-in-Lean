import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十一条（节选）　法律、法规规定的其他义务
兜底项列明的依据及事项类型
-/
def sourceTypes_3f1138a69e6d_31 : List String := ["法律", "法规"]
def sourceMatch_3f1138a69e6d_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_3f1138a69e6d_31 ∧ relation = "规定的其他义务")
theorem rule_3f1138a69e6d_31 (m v p : Bool) (c r : String) :
    sourceMatch_3f1138a69e6d_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_3f1138a69e6d_31 ∧ r = "规定的其他义务" := by
  simp [sourceMatch_3f1138a69e6d_31]
example : sourceMatch_3f1138a69e6d_31 true true true "法律" "规定的其他义务" = true := by decide
example : sourceMatch_3f1138a69e6d_31 true true true "法规" "规定的其他义务" = true := by decide
example : sourceMatch_3f1138a69e6d_31 true true true "内部工作报告" "规定的其他义务" = false := by decide
example : sourceMatch_3f1138a69e6d_31 true true false "法律" "规定的其他义务" = false := by decide
example : sourceMatch_3f1138a69e6d_31 true false true "法规" "规定的其他义务" = false := by decide
example : sourceMatch_3f1138a69e6d_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十八条（节选）　法律、法规、规章规定的其他要求
兜底项列明的依据及事项类型
-/
def sourceTypes_ba9e1a2068c9_28 : List String := ["法律", "法规", "规章"]
def sourceMatch_ba9e1a2068c9_28 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_ba9e1a2068c9_28 ∧ relation = "规定的其他要求")
theorem rule_ba9e1a2068c9_28 (m v p : Bool) (c r : String) :
    sourceMatch_ba9e1a2068c9_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ba9e1a2068c9_28 ∧ r = "规定的其他要求" := by
  simp [sourceMatch_ba9e1a2068c9_28]
example : sourceMatch_ba9e1a2068c9_28 true true true "法律" "规定的其他要求" = true := by decide
example : sourceMatch_ba9e1a2068c9_28 true true true "规章" "规定的其他要求" = true := by decide
example : sourceMatch_ba9e1a2068c9_28 true true true "内部工作报告" "规定的其他要求" = false := by decide
example : sourceMatch_ba9e1a2068c9_28 true true false "法律" "规定的其他要求" = false := by decide
example : sourceMatch_ba9e1a2068c9_28 true false true "规章" "规定的其他要求" = false := by decide
example : sourceMatch_ba9e1a2068c9_28 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
