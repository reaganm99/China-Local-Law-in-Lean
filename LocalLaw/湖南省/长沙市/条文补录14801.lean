import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第六条（节选）　城市桥梁、隧道安全管理工作应当推广应用先进技术，提高管理水平。
同一义务下的连续要求记录
-/
def check_96d06283357f_6 : Rule :=
  ⟨"城市桥梁、隧道安全管理工作", ["推广应用先进技术", "提高管理水平"]⟩
theorem rule_96d06283357f_6 (e : Evidence) :
    complete check_96d06283357f_6 e = true ↔ e.sameCase = true ∧ e.context check_96d06283357f_6.subject = .yes ∧
      (∃ a ∈ check_96d06283357f_6.actions, documented check_96d06283357f_6 e a = true) ∧
      ∀ a ∈ check_96d06283357f_6.actions, e.applicable a = .no ∨ documented check_96d06283357f_6 e a = true :=
  complete_iff check_96d06283357f_6 e
set_option maxRecDepth 4096 in
example : tests check_96d06283357f_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
