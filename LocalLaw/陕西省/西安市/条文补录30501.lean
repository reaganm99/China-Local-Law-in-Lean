import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五十一条（节选）　依照有关法律法规的规定处罚
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_d93acc19c5bc_51 : List String := ["法律", "法规"]
def sourceMatch_d93acc19c5bc_51 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_d93acc19c5bc_51 ∧ relation = "依照有关的规定处罚")
theorem rule_d93acc19c5bc_51 (m v p : Bool) (c r : String) :
    sourceMatch_d93acc19c5bc_51 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_d93acc19c5bc_51 ∧ r = "依照有关的规定处罚" := by
  simp [sourceMatch_d93acc19c5bc_51]
example : sourceMatch_d93acc19c5bc_51 true true true "法律" "依照有关的规定处罚" = true := by decide
example : sourceMatch_d93acc19c5bc_51 true true true "法规" "依照有关的规定处罚" = true := by decide
example : sourceMatch_d93acc19c5bc_51 true true true "内部工作报告" "依照有关的规定处罚" = false := by decide
example : sourceMatch_d93acc19c5bc_51 true true false "法律" "依照有关的规定处罚" = false := by decide
example : sourceMatch_d93acc19c5bc_51 true false true "法规" "依照有关的规定处罚" = false := by decide
example : sourceMatch_d93acc19c5bc_51 true true true "法律" "其他衔接事项" = false := by decide

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十三条（节选）　法律、法规另有规定
另有规定分支的适用入口
-/
def sourceTypes_c82fa09f88f7_13 : List String := ["法律", "法规"]
def sourceMatch_c82fa09f88f7_13 (sameMatter versionChecked specialRuleFound : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ specialRuleFound = true ∧
    category ∈ sourceTypes_c82fa09f88f7_13 ∧ relation = "同一事项另有规定")
theorem rule_c82fa09f88f7_13 (m v p : Bool) (c r : String) :
    sourceMatch_c82fa09f88f7_13 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_c82fa09f88f7_13 ∧ r = "同一事项另有规定" := by
  simp [sourceMatch_c82fa09f88f7_13]
example : sourceMatch_c82fa09f88f7_13 true true true "法律" "同一事项另有规定" = true := by decide
example : sourceMatch_c82fa09f88f7_13 true true true "法规" "同一事项另有规定" = true := by decide
example : sourceMatch_c82fa09f88f7_13 true true true "内部工作报告" "同一事项另有规定" = false := by decide
example : sourceMatch_c82fa09f88f7_13 true true false "法律" "同一事项另有规定" = false := by decide
example : sourceMatch_c82fa09f88f7_13 true false true "法规" "同一事项另有规定" = false := by decide
example : sourceMatch_c82fa09f88f7_13 true true true "法律" "其他衔接事项" = false := by decide

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第七十九条（节选）　依照相关法律、法规执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_bd90f033091b_79 : List String := ["法律", "法规"]
def sourceMatch_bd90f033091b_79 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_bd90f033091b_79 ∧ relation = "依照相关执行")
theorem rule_bd90f033091b_79 (m v p : Bool) (c r : String) :
    sourceMatch_bd90f033091b_79 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_bd90f033091b_79 ∧ r = "依照相关执行" := by
  simp [sourceMatch_bd90f033091b_79]
example : sourceMatch_bd90f033091b_79 true true true "法律" "依照相关执行" = true := by decide
example : sourceMatch_bd90f033091b_79 true true true "法规" "依照相关执行" = true := by decide
example : sourceMatch_bd90f033091b_79 true true true "内部工作报告" "依照相关执行" = false := by decide
example : sourceMatch_bd90f033091b_79 true true false "法律" "依照相关执行" = false := by decide
example : sourceMatch_bd90f033091b_79 true false true "法规" "依照相关执行" = false := by decide
example : sourceMatch_bd90f033091b_79 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
