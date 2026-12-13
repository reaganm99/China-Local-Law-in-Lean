import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十九条（节选）　符合有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_71ae564d8fc3_29 : List String := ["法律", "法规"]
def sourceMatch_71ae564d8fc3_29 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_71ae564d8fc3_29 ∧ relation = "符合有关的规定")
theorem rule_71ae564d8fc3_29 (m v p : Bool) (c r : String) :
    sourceMatch_71ae564d8fc3_29 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_71ae564d8fc3_29 ∧ r = "符合有关的规定" := by
  simp [sourceMatch_71ae564d8fc3_29]
example : sourceMatch_71ae564d8fc3_29 true true true "法律" "符合有关的规定" = true := by decide
example : sourceMatch_71ae564d8fc3_29 true true true "法规" "符合有关的规定" = true := by decide
example : sourceMatch_71ae564d8fc3_29 true true true "内部工作报告" "符合有关的规定" = false := by decide
example : sourceMatch_71ae564d8fc3_29 true true false "法律" "符合有关的规定" = false := by decide
example : sourceMatch_71ae564d8fc3_29 true false true "法规" "符合有关的规定" = false := by decide
example : sourceMatch_71ae564d8fc3_29 true true true "法律" "其他衔接事项" = false := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第二十七条（节选）　法律、法规规定的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_48e7f3ed55fa_27 : List String := ["法律", "法规"]
def sourceMatch_48e7f3ed55fa_27 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_48e7f3ed55fa_27 ∧ relation = "规定的其他行为")
theorem rule_48e7f3ed55fa_27 (m v p : Bool) (c r : String) :
    sourceMatch_48e7f3ed55fa_27 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_48e7f3ed55fa_27 ∧ r = "规定的其他行为" := by
  simp [sourceMatch_48e7f3ed55fa_27]
example : sourceMatch_48e7f3ed55fa_27 true true true "法律" "规定的其他行为" = true := by decide
example : sourceMatch_48e7f3ed55fa_27 true true true "法规" "规定的其他行为" = true := by decide
example : sourceMatch_48e7f3ed55fa_27 true true true "内部工作报告" "规定的其他行为" = false := by decide
example : sourceMatch_48e7f3ed55fa_27 true true false "法律" "规定的其他行为" = false := by decide
example : sourceMatch_48e7f3ed55fa_27 true false true "法规" "规定的其他行为" = false := by decide
example : sourceMatch_48e7f3ed55fa_27 true true true "法律" "其他衔接事项" = false := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第二十五条（节选）　按照国家有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_e4d6dc9cb056_25 : List String := ["法律", "法规"]
def sourceMatch_e4d6dc9cb056_25 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_e4d6dc9cb056_25 ∧ relation = "按照国家有关的规定执行")
theorem rule_e4d6dc9cb056_25 (m v p : Bool) (c r : String) :
    sourceMatch_e4d6dc9cb056_25 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_e4d6dc9cb056_25 ∧ r = "按照国家有关的规定执行" := by
  simp [sourceMatch_e4d6dc9cb056_25]
example : sourceMatch_e4d6dc9cb056_25 true true true "法律" "按照国家有关的规定执行" = true := by decide
example : sourceMatch_e4d6dc9cb056_25 true true true "法规" "按照国家有关的规定执行" = true := by decide
example : sourceMatch_e4d6dc9cb056_25 true true true "内部工作报告" "按照国家有关的规定执行" = false := by decide
example : sourceMatch_e4d6dc9cb056_25 true true false "法律" "按照国家有关的规定执行" = false := by decide
example : sourceMatch_e4d6dc9cb056_25 true false true "法规" "按照国家有关的规定执行" = false := by decide
example : sourceMatch_e4d6dc9cb056_25 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
