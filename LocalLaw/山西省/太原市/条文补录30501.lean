import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第七十二条（节选）　按照有关法律法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_95e8e9156565_72 : List String := ["法律", "法规"]
def sourceMatch_95e8e9156565_72 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_95e8e9156565_72 ∧ relation = "按照有关执行")
theorem rule_95e8e9156565_72 (m v p : Bool) (c r : String) :
    sourceMatch_95e8e9156565_72 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_95e8e9156565_72 ∧ r = "按照有关执行" := by
  simp [sourceMatch_95e8e9156565_72]
example : sourceMatch_95e8e9156565_72 true true true "法律" "按照有关执行" = true := by decide
example : sourceMatch_95e8e9156565_72 true true true "法规" "按照有关执行" = true := by decide
example : sourceMatch_95e8e9156565_72 true true true "内部工作报告" "按照有关执行" = false := by decide
example : sourceMatch_95e8e9156565_72 true true false "法律" "按照有关执行" = false := by decide
example : sourceMatch_95e8e9156565_72 true false true "法规" "按照有关执行" = false := by decide
example : sourceMatch_95e8e9156565_72 true true true "法律" "其他衔接事项" = false := by decide

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十二条（节选）　法律、法规、规章规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_be0e44880a10_12 : List String := ["法律", "法规", "规章"]
def sourceMatch_be0e44880a10_12 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_be0e44880a10_12 ∧ relation = "规定的其他职责")
theorem rule_be0e44880a10_12 (m v p : Bool) (c r : String) :
    sourceMatch_be0e44880a10_12 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_be0e44880a10_12 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_be0e44880a10_12]
example : sourceMatch_be0e44880a10_12 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_be0e44880a10_12 true true true "规章" "规定的其他职责" = true := by decide
example : sourceMatch_be0e44880a10_12 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_be0e44880a10_12 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_be0e44880a10_12 true false true "规章" "规定的其他职责" = false := by decide
example : sourceMatch_be0e44880a10_12 true true true "法律" "其他衔接事项" = false := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十一条（节选）　法律法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_58a46af76686_31 : List String := ["法律", "法规"]
def sourceMatch_58a46af76686_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_58a46af76686_31 ∧ relation = "规定的其他情形")
theorem rule_58a46af76686_31 (m v p : Bool) (c r : String) :
    sourceMatch_58a46af76686_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_58a46af76686_31 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_58a46af76686_31]
example : sourceMatch_58a46af76686_31 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_58a46af76686_31 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_58a46af76686_31 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_58a46af76686_31 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_58a46af76686_31 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_58a46af76686_31 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
