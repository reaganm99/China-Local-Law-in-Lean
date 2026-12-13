import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五十九条（节选）　由公安机关交通管理部门责令
明示程序对象和机关层级范围
-/
def participant_4e3e1f2a03cc_59 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关交通管理部门" ∧ True)
theorem rule_4e3e1f2a03cc_59 (a s : Bool) (r tier b : String) :
    participant_4e3e1f2a03cc_59 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关交通管理部门" ∧ True := by
  simp [participant_4e3e1f2a03cc_59]
example : participant_4e3e1f2a03cc_59 true true "办理方" "本级" "公安机关交通管理部门" = true := by decide
example : participant_4e3e1f2a03cc_59 true true "接收方" "本级" "公安机关交通管理部门" = false := by decide
example : participant_4e3e1f2a03cc_59 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_4e3e1f2a03cc_59 false true "办理方" "本级" "公安机关交通管理部门" = false := by decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第十八条（节选）　向公安机关申请
明示程序对象和机关层级范围
-/
def participant_6130f85cc416_18 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "公安机关" ∧ True)
theorem rule_6130f85cc416_18 (a s : Bool) (r tier b : String) :
    participant_6130f85cc416_18 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "公安机关" ∧ True := by
  simp [participant_6130f85cc416_18]
example : participant_6130f85cc416_18 true true "接收方" "本级" "公安机关" = true := by decide
example : participant_6130f85cc416_18 true true "办理方" "本级" "公安机关" = false := by decide
example : participant_6130f85cc416_18 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_6130f85cc416_18 false true "接收方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
