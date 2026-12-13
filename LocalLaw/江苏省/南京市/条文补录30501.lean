import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十二条（节选）　法律、法规规定的其他措施
兜底项列明的依据及事项类型
-/
def sourceTypes_afaf7c9fd468_12 : List String := ["法律", "法规"]
def sourceMatch_afaf7c9fd468_12 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_afaf7c9fd468_12 ∧ relation = "规定的其他措施")
theorem rule_afaf7c9fd468_12 (m v p : Bool) (c r : String) :
    sourceMatch_afaf7c9fd468_12 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_afaf7c9fd468_12 ∧ r = "规定的其他措施" := by
  simp [sourceMatch_afaf7c9fd468_12]
example : sourceMatch_afaf7c9fd468_12 true true true "法律" "规定的其他措施" = true := by decide
example : sourceMatch_afaf7c9fd468_12 true true true "法规" "规定的其他措施" = true := by decide
example : sourceMatch_afaf7c9fd468_12 true true true "内部工作报告" "规定的其他措施" = false := by decide
example : sourceMatch_afaf7c9fd468_12 true true false "法律" "规定的其他措施" = false := by decide
example : sourceMatch_afaf7c9fd468_12 true false true "法规" "规定的其他措施" = false := by decide
example : sourceMatch_afaf7c9fd468_12 true true true "法律" "其他衔接事项" = false := by decide

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第五十四条（节选）　依照有关法律、法规和规章执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ed9d801dc2e4_54 : List String := ["法律", "法规", "规章"]
def sourceMatch_ed9d801dc2e4_54 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ed9d801dc2e4_54 ∧ relation = "依照有关执行")
theorem rule_ed9d801dc2e4_54 (m v p : Bool) (c r : String) :
    sourceMatch_ed9d801dc2e4_54 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ed9d801dc2e4_54 ∧ r = "依照有关执行" := by
  simp [sourceMatch_ed9d801dc2e4_54]
example : sourceMatch_ed9d801dc2e4_54 true true true "法律" "依照有关执行" = true := by decide
example : sourceMatch_ed9d801dc2e4_54 true true true "规章" "依照有关执行" = true := by decide
example : sourceMatch_ed9d801dc2e4_54 true true true "内部工作报告" "依照有关执行" = false := by decide
example : sourceMatch_ed9d801dc2e4_54 true true false "法律" "依照有关执行" = false := by decide
example : sourceMatch_ed9d801dc2e4_54 true false true "规章" "依照有关执行" = false := by decide
example : sourceMatch_ed9d801dc2e4_54 true true true "法律" "其他衔接事项" = false := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第三十二条（节选）　法律、法规规定的其他车辆
兜底项列明的依据及事项类型
-/
def sourceTypes_0bd80b8b2bd0_32 : List String := ["法律", "法规"]
def sourceMatch_0bd80b8b2bd0_32 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0bd80b8b2bd0_32 ∧ relation = "规定的其他车辆")
theorem rule_0bd80b8b2bd0_32 (m v p : Bool) (c r : String) :
    sourceMatch_0bd80b8b2bd0_32 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0bd80b8b2bd0_32 ∧ r = "规定的其他车辆" := by
  simp [sourceMatch_0bd80b8b2bd0_32]
example : sourceMatch_0bd80b8b2bd0_32 true true true "法律" "规定的其他车辆" = true := by decide
example : sourceMatch_0bd80b8b2bd0_32 true true true "法规" "规定的其他车辆" = true := by decide
example : sourceMatch_0bd80b8b2bd0_32 true true true "内部工作报告" "规定的其他车辆" = false := by decide
example : sourceMatch_0bd80b8b2bd0_32 true true false "法律" "规定的其他车辆" = false := by decide
example : sourceMatch_0bd80b8b2bd0_32 true false true "法规" "规定的其他车辆" = false := by decide
example : sourceMatch_0bd80b8b2bd0_32 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
