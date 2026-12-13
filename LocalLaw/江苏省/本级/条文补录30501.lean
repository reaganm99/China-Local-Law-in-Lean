import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第十七条（节选）　依照国家法律、法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_1328765c49c7_17 : List String := ["法律", "法规"]
def sourceMatch_1328765c49c7_17 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_1328765c49c7_17 ∧ relation = "依照国家执行")
theorem rule_1328765c49c7_17 (m v p : Bool) (c r : String) :
    sourceMatch_1328765c49c7_17 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1328765c49c7_17 ∧ r = "依照国家执行" := by
  simp [sourceMatch_1328765c49c7_17]
example : sourceMatch_1328765c49c7_17 true true true "法律" "依照国家执行" = true := by decide
example : sourceMatch_1328765c49c7_17 true true true "法规" "依照国家执行" = true := by decide
example : sourceMatch_1328765c49c7_17 true true true "内部工作报告" "依照国家执行" = false := by decide
example : sourceMatch_1328765c49c7_17 true true false "法律" "依照国家执行" = false := by decide
example : sourceMatch_1328765c49c7_17 true false true "法规" "依照国家执行" = false := by decide
example : sourceMatch_1328765c49c7_17 true true true "法律" "其他衔接事项" = false := by decide

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第四十四条（节选）　按照有关法律、法规处理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_74545fd0383b_44 : List String := ["法律", "法规"]
def sourceMatch_74545fd0383b_44 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_74545fd0383b_44 ∧ relation = "按照有关处理")
theorem rule_74545fd0383b_44 (m v p : Bool) (c r : String) :
    sourceMatch_74545fd0383b_44 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_74545fd0383b_44 ∧ r = "按照有关处理" := by
  simp [sourceMatch_74545fd0383b_44]
example : sourceMatch_74545fd0383b_44 true true true "法律" "按照有关处理" = true := by decide
example : sourceMatch_74545fd0383b_44 true true true "法规" "按照有关处理" = true := by decide
example : sourceMatch_74545fd0383b_44 true true true "内部工作报告" "按照有关处理" = false := by decide
example : sourceMatch_74545fd0383b_44 true true false "法律" "按照有关处理" = false := by decide
example : sourceMatch_74545fd0383b_44 true false true "法规" "按照有关处理" = false := by decide
example : sourceMatch_74545fd0383b_44 true true true "法律" "其他衔接事项" = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十九条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_e69e766c658f_49 : List String := ["法律", "法规"]
def sourceMatch_e69e766c658f_49 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_e69e766c658f_49 ∧ relation = "规定的其他措施")
theorem rule_e69e766c658f_49 (m v p : Bool) (c r : String) :
    sourceMatch_e69e766c658f_49 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_e69e766c658f_49 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_e69e766c658f_49]
example : sourceMatch_e69e766c658f_49 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_e69e766c658f_49 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_e69e766c658f_49 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_e69e766c658f_49 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_e69e766c658f_49 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_e69e766c658f_49 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
