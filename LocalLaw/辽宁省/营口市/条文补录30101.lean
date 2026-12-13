import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第二十九条（节选）　由公安机关交通管理部门
明示程序对象和机关层级范围
-/
def participant_02d0249ae2b0_29 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关交通管理部门" ∧ True)
theorem rule_02d0249ae2b0_29 (a s : Bool) (r tier b : String) :
    participant_02d0249ae2b0_29 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关交通管理部门" ∧ True := by
  simp [participant_02d0249ae2b0_29]
example : participant_02d0249ae2b0_29 true true "办理方" "本级" "公安机关交通管理部门" = true := by decide
example : participant_02d0249ae2b0_29 true true "接收方" "本级" "公安机关交通管理部门" = false := by decide
example : participant_02d0249ae2b0_29 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_02d0249ae2b0_29 false true "办理方" "本级" "公安机关交通管理部门" = false := by decide

end LocalLaw.Supplement
