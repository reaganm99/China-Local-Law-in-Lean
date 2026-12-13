import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十五条（节选）　法律、法规规定的其他义务
兜底项列明的依据及事项类型
-/
def sourceTypes_2f23ad7f1a9c_35 : List String := ["法律", "法规"]
def sourceMatch_2f23ad7f1a9c_35 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_2f23ad7f1a9c_35 ∧ relation = "规定的其他义务")
theorem rule_2f23ad7f1a9c_35 (m v p : Bool) (c r : String) :
    sourceMatch_2f23ad7f1a9c_35 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2f23ad7f1a9c_35 ∧ r = "规定的其他义务" := by
  simp [sourceMatch_2f23ad7f1a9c_35]
example : sourceMatch_2f23ad7f1a9c_35 true true true "法律" "规定的其他义务" = true := by decide
example : sourceMatch_2f23ad7f1a9c_35 true true true "法规" "规定的其他义务" = true := by decide
example : sourceMatch_2f23ad7f1a9c_35 true true true "内部工作报告" "规定的其他义务" = false := by decide
example : sourceMatch_2f23ad7f1a9c_35 true true false "法律" "规定的其他义务" = false := by decide
example : sourceMatch_2f23ad7f1a9c_35 true false true "法规" "规定的其他义务" = false := by decide
example : sourceMatch_2f23ad7f1a9c_35 true true true "法律" "其他衔接事项" = false := by decide

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第四十七条（节选）　按照有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_15849bb47fa9_47 : List String := ["法律", "法规"]
def sourceMatch_15849bb47fa9_47 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_15849bb47fa9_47 ∧ relation = "按照有关的规定执行")
theorem rule_15849bb47fa9_47 (m v p : Bool) (c r : String) :
    sourceMatch_15849bb47fa9_47 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_15849bb47fa9_47 ∧ r = "按照有关的规定执行" := by
  simp [sourceMatch_15849bb47fa9_47]
example : sourceMatch_15849bb47fa9_47 true true true "法律" "按照有关的规定执行" = true := by decide
example : sourceMatch_15849bb47fa9_47 true true true "法规" "按照有关的规定执行" = true := by decide
example : sourceMatch_15849bb47fa9_47 true true true "内部工作报告" "按照有关的规定执行" = false := by decide
example : sourceMatch_15849bb47fa9_47 true true false "法律" "按照有关的规定执行" = false := by decide
example : sourceMatch_15849bb47fa9_47 true false true "法规" "按照有关的规定执行" = false := by decide
example : sourceMatch_15849bb47fa9_47 true true true "法律" "其他衔接事项" = false := by decide

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第十三条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_64f566872831_13 : List String := ["法律", "法规"]
def sourceMatch_64f566872831_13 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_64f566872831_13 ∧ relation = "同一事项另有规定")
theorem rule_64f566872831_13 (m v p : Bool) (c r : String) :
    sourceMatch_64f566872831_13 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_64f566872831_13 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_64f566872831_13]
example : sourceMatch_64f566872831_13 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_64f566872831_13 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_64f566872831_13 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_64f566872831_13 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_64f566872831_13 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_64f566872831_13 true true true "法律" "其他衔接事项" = false := by decide

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十八条（节选）　法律、行政法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_8c9a3280ebba_18 : List String := ["法律", "行政法规"]
def sourceMatch_8c9a3280ebba_18 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_8c9a3280ebba_18 ∧ relation = "同一事项另有规定")
theorem rule_8c9a3280ebba_18 (m v p : Bool) (c r : String) :
    sourceMatch_8c9a3280ebba_18 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_8c9a3280ebba_18 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_8c9a3280ebba_18]
example : sourceMatch_8c9a3280ebba_18 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_8c9a3280ebba_18 true true true "行政法规" "同一事项另有规定" = true := by decide
example : sourceMatch_8c9a3280ebba_18 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_8c9a3280ebba_18 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_8c9a3280ebba_18 true false true "行政法规" "同一事项另有规定" = false := by decide
example : sourceMatch_8c9a3280ebba_18 true true true "法律" "其他衔接事项" = false := by decide

/- 《云南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851c4b5117e
原文节选
第二条（节选）　依据法律、法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_fc47210bdaa4_2 : List String := ["法律", "法规"]
def sourceMatch_fc47210bdaa4_2 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_fc47210bdaa4_2 ∧ relation = "依据")
theorem rule_fc47210bdaa4_2 (m v p : Bool) (c r : String) :
    sourceMatch_fc47210bdaa4_2 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_fc47210bdaa4_2 ∧ r = "依据" := by
  simp [sourceMatch_fc47210bdaa4_2]
example : sourceMatch_fc47210bdaa4_2 true true true "法律" "依据" = true := by decide
example : sourceMatch_fc47210bdaa4_2 true true true "法规" "依据" = true := by decide
example : sourceMatch_fc47210bdaa4_2 true true true "内部工作报告" "依据" = false := by decide
example : sourceMatch_fc47210bdaa4_2 true true false "法律" "依据" = false := by decide
example : sourceMatch_fc47210bdaa4_2 true false true "法规" "依据" = false := by decide
example : sourceMatch_fc47210bdaa4_2 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
