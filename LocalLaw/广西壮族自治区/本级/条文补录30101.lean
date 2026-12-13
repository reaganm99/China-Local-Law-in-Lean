import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十二条（节选）　向人民法院起诉
明示程序对象和机关层级范围
-/
def participant_4857007dc93b_22 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_4857007dc93b_22 (a s : Bool) (r tier b : String) :
    participant_4857007dc93b_22 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_4857007dc93b_22]
example : participant_4857007dc93b_22 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_4857007dc93b_22 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_4857007dc93b_22 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_4857007dc93b_22 false true "接收方" "本级" "人民法院" = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第七十条（节选）　由公安机关
明示程序对象和机关层级范围
-/
def participant_fc4f32a08667_70 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_fc4f32a08667_70 (a s : Bool) (r tier b : String) :
    participant_fc4f32a08667_70 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_fc4f32a08667_70]
example : participant_fc4f32a08667_70 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_fc4f32a08667_70 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_fc4f32a08667_70 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_fc4f32a08667_70 false true "办理方" "本级" "公安机关" = false := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十九条（节选）　报县级以上人民政府有关部门批准
明示程序对象和机关层级范围
-/
def participant_2defe9659d0d_29 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "呈报对象" ∧ body = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"])
theorem rule_2defe9659d0d_29 (a s : Bool) (r tier b : String) :
    participant_2defe9659d0d_29 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "呈报对象" ∧ b = "人民政府有关部门" ∧ tier ∈ ["县级", "地级", "省级"] := by
  simp [participant_2defe9659d0d_29]
example : participant_2defe9659d0d_29 true true "呈报对象" "县级" "人民政府有关部门" = true := by decide
example : participant_2defe9659d0d_29 true true "接收方" "县级" "人民政府有关部门" = false := by decide
example : participant_2defe9659d0d_29 true true "呈报对象" "县级" "其他主体" = false := by decide
example : participant_2defe9659d0d_29 false true "呈报对象" "县级" "人民政府有关部门" = false := by decide

end LocalLaw.Supplement
