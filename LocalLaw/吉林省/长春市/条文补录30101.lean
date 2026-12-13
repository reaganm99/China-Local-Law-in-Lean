import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第二十六条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_ce4d30c74586_26 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_ce4d30c74586_26 (a s : Bool) (r tier b : String) :
    participant_ce4d30c74586_26 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ce4d30c74586_26]
example : participant_ce4d30c74586_26 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_ce4d30c74586_26 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_ce4d30c74586_26 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_ce4d30c74586_26 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
