import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第二十条（节选）　向人民法院提起诉讼
明示程序对象和机关层级范围
-/
def participant_0fd3b75f2297_20 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "接收方" ∧ body = "人民法院" ∧ True)
theorem rule_0fd3b75f2297_20 (a s : Bool) (r tier b : String) :
    participant_0fd3b75f2297_20 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "接收方" ∧ b = "人民法院" ∧ True := by
  simp [participant_0fd3b75f2297_20]
example : participant_0fd3b75f2297_20 true true "接收方" "本级" "人民法院" = true := by decide
example : participant_0fd3b75f2297_20 true true "办理方" "本级" "人民法院" = false := by decide
example : participant_0fd3b75f2297_20 true true "接收方" "本级" "其他主体" = false := by decide
example : participant_0fd3b75f2297_20 false true "接收方" "本级" "人民法院" = false := by decide

end LocalLaw.Supplement
