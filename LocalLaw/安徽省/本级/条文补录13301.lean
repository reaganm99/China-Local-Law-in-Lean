import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第三条（节选）　公共文化服务应当坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，以基层为重点，体现公益性、基本性、均等性、便利性，提高基本公共文化服务的覆盖面和适用性，保障人民群众基本文化权益。
同一义务下的连续要求记录
-/
def check_295adec6670b_3 : Rule :=
  ⟨"公共文化服务", ["坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持社会主义先进文化前进方向", "坚持以人民为中心", "坚持以社会主义核心价值观为引领", "以基层为重点", "体现公益性、基本性、均等性、便利性", "提高基本公共文化服务的覆盖面和适用性", "保障人民群众基本文化权益"]⟩
theorem rule_295adec6670b_3 (e : Evidence) :
    complete check_295adec6670b_3 e = true ↔ e.sameCase = true ∧ e.context check_295adec6670b_3.subject = .yes ∧
      (∃ a ∈ check_295adec6670b_3.actions, documented check_295adec6670b_3 e a = true) ∧
      ∀ a ∈ check_295adec6670b_3.actions, e.applicable a = .no ∨ documented check_295adec6670b_3 e a = true :=
  complete_iff check_295adec6670b_3 e
set_option maxRecDepth 4096 in
example : tests check_295adec6670b_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
