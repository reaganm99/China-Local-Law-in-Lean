import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第四条（节选）　舜帝陵的保护和管理应当坚持中国共产党的领导，贯彻文物保护工作方针，落实“保护第一、加强管理、挖掘价值、有效利用、让文物活起来”的工作要求，统筹协调文物保护、历史风貌、文化传承与经济社会发展的关系。
同一义务下的连续要求记录
-/
def check_cf17ff6df55b_4 : Rule :=
  ⟨"舜帝陵的保护和管理", ["坚持中国共产党的领导", "贯彻文物保护工作方针", "落实“保护第一、加强管理、挖掘价值、有效利用、让文物活起来”的工作要求", "统筹协调文物保护、历史风貌、文化传承与经济社会发展的关系"]⟩
theorem rule_cf17ff6df55b_4 (e : Evidence) :
    complete check_cf17ff6df55b_4 e = true ↔ e.sameCase = true ∧ e.context check_cf17ff6df55b_4.subject = .yes ∧
      (∃ a ∈ check_cf17ff6df55b_4.actions, documented check_cf17ff6df55b_4 e a = true) ∧
      ∀ a ∈ check_cf17ff6df55b_4.actions, e.applicable a = .no ∨ documented check_cf17ff6df55b_4 e a = true :=
  complete_iff check_cf17ff6df55b_4 e
set_option maxRecDepth 4096 in
example : tests check_cf17ff6df55b_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
