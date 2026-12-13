import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十五条（节选）　由公安机关交通管理部门
明示程序对象和机关层级范围
-/
def participant_e743afd45c70_45 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关交通管理部门" ∧ True)
theorem rule_e743afd45c70_45 (a s : Bool) (r tier b : String) :
    participant_e743afd45c70_45 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关交通管理部门" ∧ True := by
  simp [participant_e743afd45c70_45]
example : participant_e743afd45c70_45 true true "办理方" "本级" "公安机关交通管理部门" = true := by decide
example : participant_e743afd45c70_45 true true "接收方" "本级" "公安机关交通管理部门" = false := by decide
example : participant_e743afd45c70_45 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_e743afd45c70_45 false true "办理方" "本级" "公安机关交通管理部门" = false := by decide

end LocalLaw.Supplement
