import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二十八条（节选）　由公安机关组织
明示程序对象和机关层级范围
-/
def participant_ec363f4c69fb_28 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_ec363f4c69fb_28 (a s : Bool) (r tier b : String) :
    participant_ec363f4c69fb_28 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_ec363f4c69fb_28]
example : participant_ec363f4c69fb_28 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_ec363f4c69fb_28 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_ec363f4c69fb_28 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_ec363f4c69fb_28 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
