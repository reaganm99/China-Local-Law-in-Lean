import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三条（节选）　法律法规规定的其他家庭暴力行为
兜底项列明的依据及事项类型
-/
def sourceTypes_a22419e101fd_3 : List String := ["法律", "法规"]
def sourceMatch_a22419e101fd_3 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_a22419e101fd_3 ∧ relation = "规定的其他家庭暴力行为")
theorem rule_a22419e101fd_3 (m v p : Bool) (c r : String) :
    sourceMatch_a22419e101fd_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_a22419e101fd_3 ∧ r = "规定的其他家庭暴力行为" := by
  simp [sourceMatch_a22419e101fd_3]
example : sourceMatch_a22419e101fd_3 true true true "法律" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_a22419e101fd_3 true true true "法规" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_a22419e101fd_3 true true true "内部工作报告" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_a22419e101fd_3 true true false "法律" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_a22419e101fd_3 true false true "法规" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_a22419e101fd_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第四条（节选）　按有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_d9776e78a871_4 : List String := ["法律", "法规"]
def sourceMatch_d9776e78a871_4 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_d9776e78a871_4 ∧ relation = "按有关的规定执行")
theorem rule_d9776e78a871_4 (m v p : Bool) (c r : String) :
    sourceMatch_d9776e78a871_4 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d9776e78a871_4 ∧ r = "按有关的规定执行" := by
  simp [sourceMatch_d9776e78a871_4]
example : sourceMatch_d9776e78a871_4 true true true "法律" "按有关的规定执行" = true := by decide
example : sourceMatch_d9776e78a871_4 true true true "法规" "按有关的规定执行" = true := by decide
example : sourceMatch_d9776e78a871_4 true true true "内部工作报告" "按有关的规定执行" = false := by decide
example : sourceMatch_d9776e78a871_4 true true false "法律" "按有关的规定执行" = false := by decide
example : sourceMatch_d9776e78a871_4 true false true "法规" "按有关的规定执行" = false := by decide
example : sourceMatch_d9776e78a871_4 true true true "法律" "其他衔接事项" = false := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十三条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_58cc30052bb3_23 : List String := ["法律", "法规"]
def sourceMatch_58cc30052bb3_23 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_58cc30052bb3_23 ∧ relation = "规定的其他措施")
theorem rule_58cc30052bb3_23 (m v p : Bool) (c r : String) :
    sourceMatch_58cc30052bb3_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_58cc30052bb3_23 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_58cc30052bb3_23]
example : sourceMatch_58cc30052bb3_23 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_58cc30052bb3_23 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_58cc30052bb3_23 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_58cc30052bb3_23 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_58cc30052bb3_23 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_58cc30052bb3_23 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
