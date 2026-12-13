import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第十二条（节选）　法律、法规规定的其他条件
兜底项列明的依据及事项类型
-/
def sourceTypes_7472505594c4_12 : List String := ["法律", "法规"]
def sourceMatch_7472505594c4_12 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_7472505594c4_12 ∧ relation = "规定的其他条件")
theorem rule_7472505594c4_12 (m v p : Bool) (c r : String) :
    sourceMatch_7472505594c4_12 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_7472505594c4_12 ∧ r = "规定的其他条件" := by
  simp [sourceMatch_7472505594c4_12]
example : sourceMatch_7472505594c4_12 true true true "法律" "规定的其他条件" = true := by decide
example : sourceMatch_7472505594c4_12 true true true "法规" "规定的其他条件" = true := by decide
example : sourceMatch_7472505594c4_12 true true true "内部工作报告" "规定的其他条件" = false := by decide
example : sourceMatch_7472505594c4_12 true true false "法律" "规定的其他条件" = false := by decide
example : sourceMatch_7472505594c4_12 true false true "法规" "规定的其他条件" = false := by decide
example : sourceMatch_7472505594c4_12 true true true "法律" "其他衔接事项" = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二条（节选）　依照国家有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_5ece0de69ede_2 : List String := ["法律", "法规"]
def sourceMatch_5ece0de69ede_2 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_5ece0de69ede_2 ∧ relation = "依照国家有关的规定执行")
theorem rule_5ece0de69ede_2 (m v p : Bool) (c r : String) :
    sourceMatch_5ece0de69ede_2 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_5ece0de69ede_2 ∧ r = "依照国家有关的规定执行" := by
  simp [sourceMatch_5ece0de69ede_2]
example : sourceMatch_5ece0de69ede_2 true true true "法律" "依照国家有关的规定执行" = true := by decide
example : sourceMatch_5ece0de69ede_2 true true true "法规" "依照国家有关的规定执行" = true := by decide
example : sourceMatch_5ece0de69ede_2 true true true "内部工作报告" "依照国家有关的规定执行" = false := by decide
example : sourceMatch_5ece0de69ede_2 true true false "法律" "依照国家有关的规定执行" = false := by decide
example : sourceMatch_5ece0de69ede_2 true false true "法规" "依照国家有关的规定执行" = false := by decide
example : sourceMatch_5ece0de69ede_2 true true true "法律" "其他衔接事项" = false := by decide

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第三十九条（节选）　依照有关法律、法规的规定办理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ffa789dfe62e_39 : List String := ["法律", "法规"]
def sourceMatch_ffa789dfe62e_39 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ffa789dfe62e_39 ∧ relation = "依照有关的规定办理")
theorem rule_ffa789dfe62e_39 (m v p : Bool) (c r : String) :
    sourceMatch_ffa789dfe62e_39 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ffa789dfe62e_39 ∧ r = "依照有关的规定办理" := by
  simp [sourceMatch_ffa789dfe62e_39]
example : sourceMatch_ffa789dfe62e_39 true true true "法律" "依照有关的规定办理" = true := by decide
example : sourceMatch_ffa789dfe62e_39 true true true "法规" "依照有关的规定办理" = true := by decide
example : sourceMatch_ffa789dfe62e_39 true true true "内部工作报告" "依照有关的规定办理" = false := by decide
example : sourceMatch_ffa789dfe62e_39 true true false "法律" "依照有关的规定办理" = false := by decide
example : sourceMatch_ffa789dfe62e_39 true false true "法规" "依照有关的规定办理" = false := by decide
example : sourceMatch_ffa789dfe62e_39 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
