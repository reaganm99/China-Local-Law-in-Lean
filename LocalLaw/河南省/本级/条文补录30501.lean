import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第三十五条（节选）　法律、法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_43f39eac41b4_35 : List String := ["法律", "法规"]
def sourceMatch_43f39eac41b4_35 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_43f39eac41b4_35 ∧ relation = "规定的其他情形")
theorem rule_43f39eac41b4_35 (m v p : Bool) (c r : String) :
    sourceMatch_43f39eac41b4_35 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_43f39eac41b4_35 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_43f39eac41b4_35]
example : sourceMatch_43f39eac41b4_35 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_43f39eac41b4_35 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_43f39eac41b4_35 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_43f39eac41b4_35 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_43f39eac41b4_35 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_43f39eac41b4_35 true true true "法律" "其他衔接事项" = false := by decide

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十一条（节选）　法律、法规禁止的其他活动
兜底项列明的依据及事项类型
-/
def sourceTypes_4cc19201a494_31 : List String := ["法律", "法规"]
def sourceMatch_4cc19201a494_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_4cc19201a494_31 ∧ relation = "禁止的其他活动")
theorem rule_4cc19201a494_31 (m v p : Bool) (c r : String) :
    sourceMatch_4cc19201a494_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4cc19201a494_31 ∧ r = "禁止的其他活动" := by
  simp [sourceMatch_4cc19201a494_31]
example : sourceMatch_4cc19201a494_31 true true true "法律" "禁止的其他活动" = true := by decide
example : sourceMatch_4cc19201a494_31 true true true "法规" "禁止的其他活动" = true := by decide
example : sourceMatch_4cc19201a494_31 true true true "内部工作报告" "禁止的其他活动" = false := by decide
example : sourceMatch_4cc19201a494_31 true true false "法律" "禁止的其他活动" = false := by decide
example : sourceMatch_4cc19201a494_31 true false true "法规" "禁止的其他活动" = false := by decide
example : sourceMatch_4cc19201a494_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十一条（节选）　法律、法规禁止的其他行为
兜底项列明的依据及事项类型
-/
def sourceTypes_f39e607db339_31 : List String := ["法律", "法规"]
def sourceMatch_f39e607db339_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_f39e607db339_31 ∧ relation = "禁止的其他行为")
theorem rule_f39e607db339_31 (m v p : Bool) (c r : String) :
    sourceMatch_f39e607db339_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f39e607db339_31 ∧ r = "禁止的其他行为" := by
  simp [sourceMatch_f39e607db339_31]
example : sourceMatch_f39e607db339_31 true true true "法律" "禁止的其他行为" = true := by decide
example : sourceMatch_f39e607db339_31 true true true "法规" "禁止的其他行为" = true := by decide
example : sourceMatch_f39e607db339_31 true true true "内部工作报告" "禁止的其他行为" = false := by decide
example : sourceMatch_f39e607db339_31 true true false "法律" "禁止的其他行为" = false := by decide
example : sourceMatch_f39e607db339_31 true false true "法规" "禁止的其他行为" = false := by decide
example : sourceMatch_f39e607db339_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第四十三条（节选）　按照有关法律、法规和规章的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_759913f3cad4_43 : List String := ["法律", "法规", "规章"]
def sourceMatch_759913f3cad4_43 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_759913f3cad4_43 ∧ relation = "按照有关的规定执行")
theorem rule_759913f3cad4_43 (m v p : Bool) (c r : String) :
    sourceMatch_759913f3cad4_43 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_759913f3cad4_43 ∧ r = "按照有关的规定执行" := by
  simp [sourceMatch_759913f3cad4_43]
example : sourceMatch_759913f3cad4_43 true true true "法律" "按照有关的规定执行" = true := by decide
example : sourceMatch_759913f3cad4_43 true true true "规章" "按照有关的规定执行" = true := by decide
example : sourceMatch_759913f3cad4_43 true true true "内部工作报告" "按照有关的规定执行" = false := by decide
example : sourceMatch_759913f3cad4_43 true true false "法律" "按照有关的规定执行" = false := by decide
example : sourceMatch_759913f3cad4_43 true false true "规章" "按照有关的规定执行" = false := by decide
example : sourceMatch_759913f3cad4_43 true true true "法律" "其他衔接事项" = false := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十八条（节选）　法律、法规规定的其他权利
兜底项列明的依据及事项类型
-/
def sourceTypes_f97e84ca3def_18 : List String := ["法律", "法规"]
def sourceMatch_f97e84ca3def_18 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_f97e84ca3def_18 ∧ relation = "规定的其他权利")
theorem rule_f97e84ca3def_18 (m v p : Bool) (c r : String) :
    sourceMatch_f97e84ca3def_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f97e84ca3def_18 ∧ r = "规定的其他权利" := by
  simp [sourceMatch_f97e84ca3def_18]
example : sourceMatch_f97e84ca3def_18 true true true "法律" "规定的其他权利" = true := by decide
example : sourceMatch_f97e84ca3def_18 true true true "法规" "规定的其他权利" = true := by decide
example : sourceMatch_f97e84ca3def_18 true true true "内部工作报告" "规定的其他权利" = false := by decide
example : sourceMatch_f97e84ca3def_18 true true false "法律" "规定的其他权利" = false := by decide
example : sourceMatch_f97e84ca3def_18 true false true "法规" "规定的其他权利" = false := by decide
example : sourceMatch_f97e84ca3def_18 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
