import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二十八条（节选）　由有关部门
明示程序对象和机关层级范围
-/
def participant_7472505594c4_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "有关部门" ∧ True)
theorem rule_7472505594c4_28 (a s : Bool) (r tier b : String) :
    participant_7472505594c4_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "有关部门" ∧ True := by
  simp [participant_7472505594c4_28]
example : participant_7472505594c4_28 true true "办理方" "本级" "有关部门" = true := by decide
example : participant_7472505594c4_28 true true "接收方" "本级" "有关部门" = false := by decide
example : participant_7472505594c4_28 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_7472505594c4_28 false true "办理方" "本级" "有关部门" = false := by decide

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第五条（节选）　由自治区人民政府
明示程序对象和机关层级范围
-/
def participant_d6f02c8458f9_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_d6f02c8458f9_5 (a s : Bool) (r tier b : String) :
    participant_d6f02c8458f9_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_d6f02c8458f9_5]
example : participant_d6f02c8458f9_5 true true "办理方" "自治区" "人民政府" = true := by decide
example : participant_d6f02c8458f9_5 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_d6f02c8458f9_5 true true "办理方" "自治区" "其他主体" = false := by decide
example : participant_d6f02c8458f9_5 false true "办理方" "自治区" "人民政府" = false := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第十七条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_ebdd3694c9a4_17 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_ebdd3694c9a4_17 (a s : Bool) (r tier b : String) :
    participant_ebdd3694c9a4_17 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ebdd3694c9a4_17]
example : participant_ebdd3694c9a4_17 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_ebdd3694c9a4_17 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_ebdd3694c9a4_17 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ebdd3694c9a4_17 false true "接收方" "本级" "公安机关" = false := by decide

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第三十条（节选）　向公安机关报告
明示程序对象和机关层级范围
-/
def participant_ebdd3694c9a4_30 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_ebdd3694c9a4_30 (a s : Bool) (r tier b : String) :
    participant_ebdd3694c9a4_30 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ebdd3694c9a4_30]
example : participant_ebdd3694c9a4_30 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_ebdd3694c9a4_30 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_ebdd3694c9a4_30 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_ebdd3694c9a4_30 false true "接收方" "本级" "公安机关" = false := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第五条（节选）　由旗县级以上人民政府
明示程序对象和机关层级范围
-/
def participant_460ee8a1af61_5 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_460ee8a1af61_5 (a s : Bool) (r tier b : String) :
    participant_460ee8a1af61_5 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_460ee8a1af61_5]
example : participant_460ee8a1af61_5 true true "办理方" "县级" "人民政府" = true := by decide
example : participant_460ee8a1af61_5 true true "接收方" "县级" "人民政府" = false := by decide
example : participant_460ee8a1af61_5 true true "办理方" "县级" "其他主体" = false := by decide
example : participant_460ee8a1af61_5 false true "办理方" "县级" "人民政府" = false := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十三条（节选）　报自治区人民政府
明示程序对象和机关层级范围
-/
def participant_460ee8a1af61_13 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府" ∧ tier ∈ ["自治区"])
theorem rule_460ee8a1af61_13 (a s : Bool) (r tier b : String) :
    participant_460ee8a1af61_13 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府" ∧ tier ∈ ["自治区"] := by
  simp [participant_460ee8a1af61_13]
example : participant_460ee8a1af61_13 true true "呈报对象" "自治区" "人民政府" = true := by decide
example : participant_460ee8a1af61_13 true true "接收方" "自治区" "人民政府" = false := by decide
example : participant_460ee8a1af61_13 true true "呈报对象" "自治区" "其他主体" = false := by decide
example : participant_460ee8a1af61_13 false true "呈报对象" "自治区" "人民政府" = false := by decide

end LocalLaw.Supplement
