import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十五条（节选）　法律、行政法规规定的其他事项
兜底项列明的依据及事项类型
-/
def sourceTypes_971ca9ff90e5_25 : List String := ["法律", "行政法规"]
def sourceMatch_971ca9ff90e5_25 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_971ca9ff90e5_25 ∧ relation = "规定的其他事项")
theorem rule_971ca9ff90e5_25 (m v p : Bool) (c r : String) :
    sourceMatch_971ca9ff90e5_25 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_971ca9ff90e5_25 ∧ r = "规定的其他事项" := by
  simp [sourceMatch_971ca9ff90e5_25]
example : sourceMatch_971ca9ff90e5_25 true true true "法律" "规定的其他事项" = true := by decide
example : sourceMatch_971ca9ff90e5_25 true true true "行政法规" "规定的其他事项" = true := by decide
example : sourceMatch_971ca9ff90e5_25 true true true "内部工作报告" "规定的其他事项" = false := by decide
example : sourceMatch_971ca9ff90e5_25 true true false "法律" "规定的其他事项" = false := by decide
example : sourceMatch_971ca9ff90e5_25 true false true "行政法规" "规定的其他事项" = false := by decide
example : sourceMatch_971ca9ff90e5_25 true true true "法律" "其他衔接事项" = false := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十六条（节选）　按有关法律、法规的规定办理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_b18bf3acba7a_46 : List String := ["法律", "法规"]
def sourceMatch_b18bf3acba7a_46 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_b18bf3acba7a_46 ∧ relation = "按有关的规定办理")
theorem rule_b18bf3acba7a_46 (m v p : Bool) (c r : String) :
    sourceMatch_b18bf3acba7a_46 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b18bf3acba7a_46 ∧ r = "按有关的规定办理" := by
  simp [sourceMatch_b18bf3acba7a_46]
example : sourceMatch_b18bf3acba7a_46 true true true "法律" "按有关的规定办理" = true := by decide
example : sourceMatch_b18bf3acba7a_46 true true true "法规" "按有关的规定办理" = true := by decide
example : sourceMatch_b18bf3acba7a_46 true true true "内部工作报告" "按有关的规定办理" = false := by decide
example : sourceMatch_b18bf3acba7a_46 true true false "法律" "按有关的规定办理" = false := by decide
example : sourceMatch_b18bf3acba7a_46 true false true "法规" "按有关的规定办理" = false := by decide
example : sourceMatch_b18bf3acba7a_46 true true true "法律" "其他衔接事项" = false := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第六十七条（节选）　按照相关法律法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_e344322d1fe5_67 : List String := ["法律", "法规"]
def sourceMatch_e344322d1fe5_67 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_e344322d1fe5_67 ∧ relation = "按照相关执行")
theorem rule_e344322d1fe5_67 (m v p : Bool) (c r : String) :
    sourceMatch_e344322d1fe5_67 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_e344322d1fe5_67 ∧ r = "按照相关执行" := by
  simp [sourceMatch_e344322d1fe5_67]
example : sourceMatch_e344322d1fe5_67 true true true "法律" "按照相关执行" = true := by decide
example : sourceMatch_e344322d1fe5_67 true true true "法规" "按照相关执行" = true := by decide
example : sourceMatch_e344322d1fe5_67 true true true "内部工作报告" "按照相关执行" = false := by decide
example : sourceMatch_e344322d1fe5_67 true true false "法律" "按照相关执行" = false := by decide
example : sourceMatch_e344322d1fe5_67 true false true "法规" "按照相关执行" = false := by decide
example : sourceMatch_e344322d1fe5_67 true true true "法律" "其他衔接事项" = false := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十八条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_b90efb018fd0_18 : List String := ["法律", "行政法规"]
def sourceMatch_b90efb018fd0_18 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_b90efb018fd0_18 ∧ relation = "同一事项另有规定")
theorem rule_b90efb018fd0_18 (m v p : Bool) (c r : String) :
    sourceMatch_b90efb018fd0_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b90efb018fd0_18 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_b90efb018fd0_18]
example : sourceMatch_b90efb018fd0_18 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_b90efb018fd0_18 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_b90efb018fd0_18 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_b90efb018fd0_18 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_b90efb018fd0_18 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_b90efb018fd0_18 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
