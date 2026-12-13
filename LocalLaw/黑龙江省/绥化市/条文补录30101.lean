import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第五十四条（节选）　由当地人民政府
明示程序对象和机关层级范围
-/
def participant_210b5451dcb0_54 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "人民政府" ∧ tier ∈ ["当地"])
theorem rule_210b5451dcb0_54 (a s : Bool) (r tier b : String) :
    participant_210b5451dcb0_54 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "人民政府" ∧ tier ∈ ["当地"] := by
  simp [participant_210b5451dcb0_54]
example : participant_210b5451dcb0_54 true true "办理方" "当地" "人民政府" = true := by decide
example : participant_210b5451dcb0_54 true true "接收方" "当地" "人民政府" = false := by decide
example : participant_210b5451dcb0_54 true true "办理方" "当地" "其他主体" = false := by decide
example : participant_210b5451dcb0_54 false true "办理方" "当地" "人民政府" = false := by decide

end LocalLaw.Supplement
