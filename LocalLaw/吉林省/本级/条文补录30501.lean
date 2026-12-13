import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十七条（节选）　遵守法律和法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_f9c75906eda6_17 : List String := ["法律", "法规"]
def sourceMatch_f9c75906eda6_17 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_f9c75906eda6_17 ∧ relation = "遵守")
theorem rule_f9c75906eda6_17 (m v p : Bool) (c r : String) :
    sourceMatch_f9c75906eda6_17 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f9c75906eda6_17 ∧ r = "遵守" := by
  simp [sourceMatch_f9c75906eda6_17]
example : sourceMatch_f9c75906eda6_17 true true true "法律" "遵守" = true := by decide
example : sourceMatch_f9c75906eda6_17 true true true "法规" "遵守" = true := by decide
example : sourceMatch_f9c75906eda6_17 true true true "内部工作报告" "遵守" = false := by decide
example : sourceMatch_f9c75906eda6_17 true true false "法律" "遵守" = false := by decide
example : sourceMatch_f9c75906eda6_17 true false true "法规" "遵守" = false := by decide
example : sourceMatch_f9c75906eda6_17 true true true "法律" "其他衔接事项" = false := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第三条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_ab354f853351_3 : List String := ["法律", "行政法规"]
def sourceMatch_ab354f853351_3 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_ab354f853351_3 ∧ relation = "同一事项另有规定")
theorem rule_ab354f853351_3 (m v p : Bool) (c r : String) :
    sourceMatch_ab354f853351_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ab354f853351_3 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_ab354f853351_3]
example : sourceMatch_ab354f853351_3 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_ab354f853351_3 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_ab354f853351_3 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_ab354f853351_3 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_ab354f853351_3 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_ab354f853351_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十二条（节选）　法律、法规规定的其他途径
兜底项列明的依据及事项类型
-/
def sourceTypes_7e9aa5386f95_22 : List String := ["法律", "法规"]
def sourceMatch_7e9aa5386f95_22 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_7e9aa5386f95_22 ∧ relation = "规定的其他途径")
theorem rule_7e9aa5386f95_22 (m v p : Bool) (c r : String) :
    sourceMatch_7e9aa5386f95_22 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_7e9aa5386f95_22 ∧ r = "规定的其他途径" := by
  simp [sourceMatch_7e9aa5386f95_22]
example : sourceMatch_7e9aa5386f95_22 true true true "法律" "规定的其他途径" = true := by decide
example : sourceMatch_7e9aa5386f95_22 true true true "法规" "规定的其他途径" = true := by decide
example : sourceMatch_7e9aa5386f95_22 true true true "内部工作报告" "规定的其他途径" = false := by decide
example : sourceMatch_7e9aa5386f95_22 true true false "法律" "规定的其他途径" = false := by decide
example : sourceMatch_7e9aa5386f95_22 true false true "法规" "规定的其他途径" = false := by decide
example : sourceMatch_7e9aa5386f95_22 true true true "法律" "其他衔接事项" = false := by decide

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第二十三条（节选）　按有关法律、法规、规章办理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_c55ebd8bb030_23 : List String := ["法律", "法规", "规章"]
def sourceMatch_c55ebd8bb030_23 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_c55ebd8bb030_23 ∧ relation = "按有关办理")
theorem rule_c55ebd8bb030_23 (m v p : Bool) (c r : String) :
    sourceMatch_c55ebd8bb030_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c55ebd8bb030_23 ∧ r = "按有关办理" := by
  simp [sourceMatch_c55ebd8bb030_23]
example : sourceMatch_c55ebd8bb030_23 true true true "法律" "按有关办理" = true := by decide
example : sourceMatch_c55ebd8bb030_23 true true true "规章" "按有关办理" = true := by decide
example : sourceMatch_c55ebd8bb030_23 true true true "内部工作报告" "按有关办理" = false := by decide
example : sourceMatch_c55ebd8bb030_23 true true false "法律" "按有关办理" = false := by decide
example : sourceMatch_c55ebd8bb030_23 true false true "规章" "按有关办理" = false := by decide
example : sourceMatch_c55ebd8bb030_23 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
