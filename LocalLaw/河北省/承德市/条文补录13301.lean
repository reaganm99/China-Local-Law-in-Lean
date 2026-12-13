import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三条（节选）　基层矛盾纠纷排查化解工作应当坚持中国共产党的领导，坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持源头预防、公平合法、平等自愿、社会参与、高效便捷的原则。
同一义务下的连续要求记录
-/
def check_c6a337a87b6d_3 : Rule :=
  ⟨"基层矛盾纠纷排查化解工作", ["坚持中国共产党的领导", "坚持以人民为中心的发展思想", "坚持和发展新时代“枫桥经验”", "坚持源头预防、公平合法、平等自愿、社会参与、高效便捷的原则"]⟩
theorem rule_c6a337a87b6d_3 (e : Evidence) :
    complete check_c6a337a87b6d_3 e = true ↔ e.sameCase = true ∧ e.context check_c6a337a87b6d_3.subject = .yes ∧
      (∃ a ∈ check_c6a337a87b6d_3.actions, documented check_c6a337a87b6d_3 e a = true) ∧
      ∀ a ∈ check_c6a337a87b6d_3.actions, e.applicable a = .no ∨ documented check_c6a337a87b6d_3 e a = true :=
  complete_iff check_c6a337a87b6d_3 e
set_option maxRecDepth 4096 in
example : tests check_c6a337a87b6d_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
