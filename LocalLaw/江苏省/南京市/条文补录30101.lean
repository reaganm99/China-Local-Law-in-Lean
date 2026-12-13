import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十一条（节选）　由市财政部门
明示程序对象和机关层级范围
-/
def participant_7d869faea8dd_21 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "财政部门" ∧ tier ∈ ["市"])
theorem rule_7d869faea8dd_21 (a s : Bool) (r tier b : String) :
    participant_7d869faea8dd_21 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "财政部门" ∧ tier ∈ ["市"] := by
  simp [participant_7d869faea8dd_21]
example : participant_7d869faea8dd_21 true true "办理方" "市" "财政部门" = true := by decide
example : participant_7d869faea8dd_21 true true "接收方" "市" "财政部门" = false := by decide
example : participant_7d869faea8dd_21 true true "办理方" "市" "其他主体" = false := by decide
example : participant_7d869faea8dd_21 false true "办理方" "市" "财政部门" = false := by decide

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第二十九条（节选）　由公安机关依法
明示程序对象和机关层级范围
-/
def participant_fffddb5d76b9_29 (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "办理方" ∧ body = "公安机关" ∧ True)
theorem rule_fffddb5d76b9_29 (a s : Bool) (r tier b : String) :
    participant_fffddb5d76b9_29 a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "办理方" ∧ b = "公安机关" ∧ True := by
  simp [participant_fffddb5d76b9_29]
example : participant_fffddb5d76b9_29 true true "办理方" "本级" "公安机关" = true := by decide
example : participant_fffddb5d76b9_29 true true "接收方" "本级" "公安机关" = false := by decide
example : participant_fffddb5d76b9_29 true true "办理方" "本级" "其他主体" = false := by decide
example : participant_fffddb5d76b9_29 false true "办理方" "本级" "公安机关" = false := by decide

end LocalLaw.Supplement
