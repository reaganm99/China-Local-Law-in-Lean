import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七十条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_41d7b33bcc53_70 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_41d7b33bcc53_70 (a s : Bool) (r tier b : String) :
    participant_41d7b33bcc53_70 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_41d7b33bcc53_70]
example : participant_41d7b33bcc53_70 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_41d7b33bcc53_70 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_41d7b33bcc53_70 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_41d7b33bcc53_70 false true "办理方" "本级" "公安机关" = false := by decide

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十五条（节选）　向当地公安机关交通管理部门申请
明示程序对象和机关层级范围
-/
def participant_316db6803b46_25 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关交通管理部门" ∧ tier ∈ ["当地"])
theorem rule_316db6803b46_25 (a s : Bool) (r tier b : String) :
    participant_316db6803b46_25 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关交通管理部门" ∧ tier ∈ ["当地"] := by
  simp [participant_316db6803b46_25]
example : participant_316db6803b46_25 true true "接收方" "当地" "公安机关交通管理部门" = true := by decide
example : participant_316db6803b46_25 true true "办理方" "当地" "公安机关交通管理部门" = false := by decide
example : participant_316db6803b46_25 true true "接收方" "当地" "其他主体" = false := by decide
example : participant_316db6803b46_25 false true "接收方" "当地" "公安机关交通管理部门" = false := by decide

end LocalLaw.Supplement
