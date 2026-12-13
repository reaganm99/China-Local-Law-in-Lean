import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第二十九条（节选）　由市人民政府生态环境主管部门
明示程序对象和机关层级范围
-/
def participant_84ac870ae1df_29 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府生态环境主管部门" ∧ tier ∈ ["市"])
theorem rule_84ac870ae1df_29 (a s : Bool) (r tier b : String) :
    participant_84ac870ae1df_29 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府生态环境主管部门" ∧ tier ∈ ["市"] := by
  simp [participant_84ac870ae1df_29]
example : participant_84ac870ae1df_29 true true "办理方" "市" "人民政府生态环境主管部门" = true := by decide
example : participant_84ac870ae1df_29 true true "接收方" "市" "人民政府生态环境主管部门" = false := by decide
example : participant_84ac870ae1df_29 true true "办理方" "市" "其他主体" = false := by decide
example : participant_84ac870ae1df_29 false true "办理方" "市" "人民政府生态环境主管部门" = false := by decide

end LocalLaw.Supplement
