import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十八条（节选）　向有关部门报告
明示程序对象和机关层级范围
-/
def participant_a5c6ea98f137_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "有关部门" ∧ True)
theorem rule_a5c6ea98f137_28 (a s : Bool) (r tier b : String) :
    participant_a5c6ea98f137_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "有关部门" ∧ True := by
  simp [participant_a5c6ea98f137_28]
example : participant_a5c6ea98f137_28 true true "接收方" "本级" "有关部门" = true := by decide
example : participant_a5c6ea98f137_28 true true "办理方" "本级" "有关部门" = false := by decide
example : participant_a5c6ea98f137_28 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_a5c6ea98f137_28 false true "接收方" "本级" "有关部门" = false := by decide

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第二十五条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_23e5babcda3f_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_23e5babcda3f_25 (a s : Bool) (r tier b : String) :
    participant_23e5babcda3f_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_23e5babcda3f_25]
example : participant_23e5babcda3f_25 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_23e5babcda3f_25 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_23e5babcda3f_25 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_23e5babcda3f_25 false true "办理方" "本级" "公安机关" = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第十八条（节选）　由上一级人民政府
明示程序对象和机关层级范围
-/
def participant_633c78c6f876_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["上一级"])
theorem rule_633c78c6f876_18 (a s : Bool) (r tier b : String) :
    participant_633c78c6f876_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["上一级"] := by
  simp [participant_633c78c6f876_18]
example : participant_633c78c6f876_18 true true "办理方" "上一级" "人民政府" = true := by decide
example : participant_633c78c6f876_18 true true "接收方" "上一级" "人民政府" = false := by decide
example : participant_633c78c6f876_18 true true "办理方" "上一级" "其他主体" = false := by decide
example : participant_633c78c6f876_18 false true "办理方" "上一级" "人民政府" = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第三十一条（节选）　由上一级人民政府
明示程序对象和机关层级范围
-/
def participant_633c78c6f876_31 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["上一级"])
theorem rule_633c78c6f876_31 (a s : Bool) (r tier b : String) :
    participant_633c78c6f876_31 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["上一级"] := by
  simp [participant_633c78c6f876_31]
example : participant_633c78c6f876_31 true true "办理方" "上一级" "人民政府" = true := by decide
example : participant_633c78c6f876_31 true true "接收方" "上一级" "人民政府" = false := by decide
example : participant_633c78c6f876_31 true true "办理方" "上一级" "其他主体" = false := by decide
example : participant_633c78c6f876_31 false true "办理方" "上一级" "人民政府" = false := by decide

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第十三条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_a0dd52356138_13 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_a0dd52356138_13 (a s : Bool) (r tier b : String) :
    participant_a0dd52356138_13 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_a0dd52356138_13]
example : participant_a0dd52356138_13 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_a0dd52356138_13 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_a0dd52356138_13 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_a0dd52356138_13 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
