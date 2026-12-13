import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十三条（节选）　按照国家有关法律、法规的规定处理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_f748abf5ed92_23 : List String := ["法律", "法规"]
def sourceMatch_f748abf5ed92_23 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_f748abf5ed92_23 ∧ relation = "按照国家有关的规定处理")
theorem rule_f748abf5ed92_23 (m v p : Bool) (c r : String) :
    sourceMatch_f748abf5ed92_23 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f748abf5ed92_23 ∧ r = "按照国家有关的规定处理" := by
  simp [sourceMatch_f748abf5ed92_23]
example : sourceMatch_f748abf5ed92_23 true true true "法律" "按照国家有关的规定处理" = true := by decide
example : sourceMatch_f748abf5ed92_23 true true true "法规" "按照国家有关的规定处理" = true := by decide
example : sourceMatch_f748abf5ed92_23 true true true "内部工作报告" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_f748abf5ed92_23 true true false "法律" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_f748abf5ed92_23 true false true "法规" "按照国家有关的规定处理" = false := by decide
example : sourceMatch_f748abf5ed92_23 true true true "法律" "其他衔接事项" = false := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七条（节选）　依照法律、法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_06c0be1e6aae_7 : List String := ["法律", "法规"]
def sourceMatch_06c0be1e6aae_7 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_06c0be1e6aae_7 ∧ relation = "依照")
theorem rule_06c0be1e6aae_7 (m v p : Bool) (c r : String) :
    sourceMatch_06c0be1e6aae_7 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_06c0be1e6aae_7 ∧ r = "依照" := by
  simp [sourceMatch_06c0be1e6aae_7]
example : sourceMatch_06c0be1e6aae_7 true true true "法律" "依照" = true := by decide
example : sourceMatch_06c0be1e6aae_7 true true true "法规" "依照" = true := by decide
example : sourceMatch_06c0be1e6aae_7 true true true "内部工作报告" "依照" = false := by decide
example : sourceMatch_06c0be1e6aae_7 true true false "法律" "依照" = false := by decide
example : sourceMatch_06c0be1e6aae_7 true false true "法规" "依照" = false := by decide
example : sourceMatch_06c0be1e6aae_7 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
