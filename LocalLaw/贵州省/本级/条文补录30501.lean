import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十一条（节选）　符合有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_b2202d0dd9e2_31 : List String := ["法律", "法规"]
def sourceMatch_b2202d0dd9e2_31 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_b2202d0dd9e2_31 ∧ relation = "符合有关的规定")
theorem rule_b2202d0dd9e2_31 (m v p : Bool) (c r : String) :
    sourceMatch_b2202d0dd9e2_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b2202d0dd9e2_31 ∧ r = "符合有关的规定" := by
  simp [sourceMatch_b2202d0dd9e2_31]
example : sourceMatch_b2202d0dd9e2_31 true true true "法律" "符合有关的规定" = true := by decide
example : sourceMatch_b2202d0dd9e2_31 true true true "法规" "符合有关的规定" = true := by decide
example : sourceMatch_b2202d0dd9e2_31 true true true "内部工作报告" "符合有关的规定" = false := by decide
example : sourceMatch_b2202d0dd9e2_31 true true false "法律" "符合有关的规定" = false := by decide
example : sourceMatch_b2202d0dd9e2_31 true false true "法规" "符合有关的规定" = false := by decide
example : sourceMatch_b2202d0dd9e2_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三十三条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_fd9490a6d090_33 : List String := ["法律", "法规"]
def sourceMatch_fd9490a6d090_33 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_fd9490a6d090_33 ∧ relation = "规定的其他职责")
theorem rule_fd9490a6d090_33 (m v p : Bool) (c r : String) :
    sourceMatch_fd9490a6d090_33 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_fd9490a6d090_33 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_fd9490a6d090_33]
example : sourceMatch_fd9490a6d090_33 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_fd9490a6d090_33 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_fd9490a6d090_33 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_fd9490a6d090_33 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_fd9490a6d090_33 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_fd9490a6d090_33 true true true "法律" "其他衔接事项" = false := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十二条（节选）　依照有关法律、法规、规章的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_5ca8e990f689_22 : List String := ["法律", "法规", "规章"]
def sourceMatch_5ca8e990f689_22 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_5ca8e990f689_22 ∧ relation = "依照有关的规定")
theorem rule_5ca8e990f689_22 (m v p : Bool) (c r : String) :
    sourceMatch_5ca8e990f689_22 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_5ca8e990f689_22 ∧ r = "依照有关的规定" := by
  simp [sourceMatch_5ca8e990f689_22]
example : sourceMatch_5ca8e990f689_22 true true true "法律" "依照有关的规定" = true := by decide
example : sourceMatch_5ca8e990f689_22 true true true "规章" "依照有关的规定" = true := by decide
example : sourceMatch_5ca8e990f689_22 true true true "内部工作报告" "依照有关的规定" = false := by decide
example : sourceMatch_5ca8e990f689_22 true true false "法律" "依照有关的规定" = false := by decide
example : sourceMatch_5ca8e990f689_22 true false true "规章" "依照有关的规定" = false := by decide
example : sourceMatch_5ca8e990f689_22 true true true "法律" "其他衔接事项" = false := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第三十九条（节选）　按照有关法律法规处理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_11dd5901e280_39 : List String := ["法律", "法规"]
def sourceMatch_11dd5901e280_39 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_11dd5901e280_39 ∧ relation = "按照有关处理")
theorem rule_11dd5901e280_39 (m v p : Bool) (c r : String) :
    sourceMatch_11dd5901e280_39 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_11dd5901e280_39 ∧ r = "按照有关处理" := by
  simp [sourceMatch_11dd5901e280_39]
example : sourceMatch_11dd5901e280_39 true true true "法律" "按照有关处理" = true := by decide
example : sourceMatch_11dd5901e280_39 true true true "法规" "按照有关处理" = true := by decide
example : sourceMatch_11dd5901e280_39 true true true "内部工作报告" "按照有关处理" = false := by decide
example : sourceMatch_11dd5901e280_39 true true false "法律" "按照有关处理" = false := by decide
example : sourceMatch_11dd5901e280_39 true false true "法规" "按照有关处理" = false := by decide
example : sourceMatch_11dd5901e280_39 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
