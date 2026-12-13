import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第三十一条（节选）　依照有关法律、法规的规定办理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_71d2fef7b361_31 : List String := ["法律", "法规"]
def sourceMatch_71d2fef7b361_31 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_71d2fef7b361_31 ∧ relation = "依照有关的规定办理")
theorem rule_71d2fef7b361_31 (m v p : Bool) (c r : String) :
    sourceMatch_71d2fef7b361_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_71d2fef7b361_31 ∧ r = "依照有关的规定办理" := by
  simp [sourceMatch_71d2fef7b361_31]
example : sourceMatch_71d2fef7b361_31 true true true "法律" "依照有关的规定办理" = true := by decide
example : sourceMatch_71d2fef7b361_31 true true true "法规" "依照有关的规定办理" = true := by decide
example : sourceMatch_71d2fef7b361_31 true true true "内部工作报告" "依照有关的规定办理" = false := by decide
example : sourceMatch_71d2fef7b361_31 true true false "法律" "依照有关的规定办理" = false := by decide
example : sourceMatch_71d2fef7b361_31 true false true "法规" "依照有关的规定办理" = false := by decide
example : sourceMatch_71d2fef7b361_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十条（节选）　符合有关法律、法规规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_0b4d06f02c98_20 : List String := ["法律", "法规"]
def sourceMatch_0b4d06f02c98_20 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_0b4d06f02c98_20 ∧ relation = "符合有关规定")
theorem rule_0b4d06f02c98_20 (m v p : Bool) (c r : String) :
    sourceMatch_0b4d06f02c98_20 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0b4d06f02c98_20 ∧ r = "符合有关规定" := by
  simp [sourceMatch_0b4d06f02c98_20]
example : sourceMatch_0b4d06f02c98_20 true true true "法律" "符合有关规定" = true := by decide
example : sourceMatch_0b4d06f02c98_20 true true true "法规" "符合有关规定" = true := by decide
example : sourceMatch_0b4d06f02c98_20 true true true "内部工作报告" "符合有关规定" = false := by decide
example : sourceMatch_0b4d06f02c98_20 true true false "法律" "符合有关规定" = false := by decide
example : sourceMatch_0b4d06f02c98_20 true false true "法规" "符合有关规定" = false := by decide
example : sourceMatch_0b4d06f02c98_20 true true true "法律" "其他衔接事项" = false := by decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文节选
第五条（节选）　法律、法规规定的其他地点
兜底项列明的依据及事项类型
-/
def sourceTypes_6ec4b6f58f1c_5 : List String := ["法律", "法规"]
def sourceMatch_6ec4b6f58f1c_5 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_6ec4b6f58f1c_5 ∧ relation = "规定的其他地点")
theorem rule_6ec4b6f58f1c_5 (m v p : Bool) (c r : String) :
    sourceMatch_6ec4b6f58f1c_5 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_6ec4b6f58f1c_5 ∧ r = "规定的其他地点" := by
  simp [sourceMatch_6ec4b6f58f1c_5]
example : sourceMatch_6ec4b6f58f1c_5 true true true "法律" "规定的其他地点" = true := by decide
example : sourceMatch_6ec4b6f58f1c_5 true true true "法规" "规定的其他地点" = true := by decide
example : sourceMatch_6ec4b6f58f1c_5 true true true "内部工作报告" "规定的其他地点" = false := by decide
example : sourceMatch_6ec4b6f58f1c_5 true true false "法律" "规定的其他地点" = false := by decide
example : sourceMatch_6ec4b6f58f1c_5 true false true "法规" "规定的其他地点" = false := by decide
example : sourceMatch_6ec4b6f58f1c_5 true true true "法律" "其他衔接事项" = false := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十七条（节选）　按照有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_d77b6c85b624_27 : List String := ["法律", "法规"]
def sourceMatch_d77b6c85b624_27 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_d77b6c85b624_27 ∧ relation = "按照有关的规定执行")
theorem rule_d77b6c85b624_27 (m v p : Bool) (c r : String) :
    sourceMatch_d77b6c85b624_27 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d77b6c85b624_27 ∧ r = "按照有关的规定执行" := by
  simp [sourceMatch_d77b6c85b624_27]
example : sourceMatch_d77b6c85b624_27 true true true "法律" "按照有关的规定执行" = true := by decide
example : sourceMatch_d77b6c85b624_27 true true true "法规" "按照有关的规定执行" = true := by decide
example : sourceMatch_d77b6c85b624_27 true true true "内部工作报告" "按照有关的规定执行" = false := by decide
example : sourceMatch_d77b6c85b624_27 true true false "法律" "按照有关的规定执行" = false := by decide
example : sourceMatch_d77b6c85b624_27 true false true "法规" "按照有关的规定执行" = false := by decide
example : sourceMatch_d77b6c85b624_27 true true true "法律" "其他衔接事项" = false := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十五条（节选）　法律、法规规定的其他安全运营职责
兜底项列明的依据及事项类型
-/
def sourceTypes_2ed894ca30c5_25 : List String := ["法律", "法规"]
def sourceMatch_2ed894ca30c5_25 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_2ed894ca30c5_25 ∧ relation = "规定的其他安全运营职责")
theorem rule_2ed894ca30c5_25 (m v p : Bool) (c r : String) :
    sourceMatch_2ed894ca30c5_25 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2ed894ca30c5_25 ∧ r = "规定的其他安全运营职责" := by
  simp [sourceMatch_2ed894ca30c5_25]
example : sourceMatch_2ed894ca30c5_25 true true true "法律" "规定的其他安全运营职责" = true := by decide
example : sourceMatch_2ed894ca30c5_25 true true true "法规" "规定的其他安全运营职责" = true := by decide
example : sourceMatch_2ed894ca30c5_25 true true true "内部工作报告" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_2ed894ca30c5_25 true true false "法律" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_2ed894ca30c5_25 true false true "法规" "规定的其他安全运营职责" = false := by decide
example : sourceMatch_2ed894ca30c5_25 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
