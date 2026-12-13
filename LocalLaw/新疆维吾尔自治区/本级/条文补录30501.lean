import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第五条（节选）　法律、法规规定的其他职责
兜底项列明的依据及事项类型
-/
def sourceTypes_9b4a4ddc488d_5 : List String := ["法律", "法规"]
def sourceMatch_9b4a4ddc488d_5 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_9b4a4ddc488d_5 ∧ relation = "规定的其他职责")
theorem rule_9b4a4ddc488d_5 (m v p : Bool) (c r : String) :
    sourceMatch_9b4a4ddc488d_5 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_9b4a4ddc488d_5 ∧ r = "规定的其他职责" := by
  simp [sourceMatch_9b4a4ddc488d_5]
example : sourceMatch_9b4a4ddc488d_5 true true true "法律" "规定的其他职责" = true := by decide
example : sourceMatch_9b4a4ddc488d_5 true true true "法规" "规定的其他职责" = true := by decide
example : sourceMatch_9b4a4ddc488d_5 true true true "内部工作报告" "规定的其他职责" = false := by decide
example : sourceMatch_9b4a4ddc488d_5 true true false "法律" "规定的其他职责" = false := by decide
example : sourceMatch_9b4a4ddc488d_5 true false true "法规" "规定的其他职责" = false := by decide
example : sourceMatch_9b4a4ddc488d_5 true true true "法律" "其他衔接事项" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第二条（节选）　依照相关法律法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_63e1be03f22c_2 : List String := ["法律", "法规"]
def sourceMatch_63e1be03f22c_2 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_63e1be03f22c_2 ∧ relation = "依照相关的规定执行")
theorem rule_63e1be03f22c_2 (m v p : Bool) (c r : String) :
    sourceMatch_63e1be03f22c_2 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_63e1be03f22c_2 ∧ r = "依照相关的规定执行" := by
  simp [sourceMatch_63e1be03f22c_2]
example : sourceMatch_63e1be03f22c_2 true true true "法律" "依照相关的规定执行" = true := by decide
example : sourceMatch_63e1be03f22c_2 true true true "法规" "依照相关的规定执行" = true := by decide
example : sourceMatch_63e1be03f22c_2 true true true "内部工作报告" "依照相关的规定执行" = false := by decide
example : sourceMatch_63e1be03f22c_2 true true false "法律" "依照相关的规定执行" = false := by decide
example : sourceMatch_63e1be03f22c_2 true false true "法规" "依照相关的规定执行" = false := by decide
example : sourceMatch_63e1be03f22c_2 true true true "法律" "其他衔接事项" = false := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第五十一条（节选）　遵守法律法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_4959a571f2ad_51 : List String := ["法律", "法规"]
def sourceMatch_4959a571f2ad_51 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_4959a571f2ad_51 ∧ relation = "遵守")
theorem rule_4959a571f2ad_51 (m v p : Bool) (c r : String) :
    sourceMatch_4959a571f2ad_51 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4959a571f2ad_51 ∧ r = "遵守" := by
  simp [sourceMatch_4959a571f2ad_51]
example : sourceMatch_4959a571f2ad_51 true true true "法律" "遵守" = true := by decide
example : sourceMatch_4959a571f2ad_51 true true true "法规" "遵守" = true := by decide
example : sourceMatch_4959a571f2ad_51 true true true "内部工作报告" "遵守" = false := by decide
example : sourceMatch_4959a571f2ad_51 true true false "法律" "遵守" = false := by decide
example : sourceMatch_4959a571f2ad_51 true false true "法规" "遵守" = false := by decide
example : sourceMatch_4959a571f2ad_51 true true true "法律" "其他衔接事项" = false := by decide

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十九条（节选）　法律、法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_4dbc59060259_29 : List String := ["法律", "法规"]
def sourceMatch_4dbc59060259_29 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_4dbc59060259_29 ∧ relation = "规定的其他情形")
theorem rule_4dbc59060259_29 (m v p : Bool) (c r : String) :
    sourceMatch_4dbc59060259_29 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4dbc59060259_29 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_4dbc59060259_29]
example : sourceMatch_4dbc59060259_29 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_4dbc59060259_29 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_4dbc59060259_29 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_4dbc59060259_29 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_4dbc59060259_29 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_4dbc59060259_29 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
