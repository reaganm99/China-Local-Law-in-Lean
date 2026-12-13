import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十九条（节选）　任何单位和个人都应当尊重执法人员，对其依法履行职务的行为予以配合。
同一义务下的连续要求记录
-/
def check_58a46af76686_59 : Rule :=
  ⟨"任何单位和个人都", ["尊重执法人员", "对其依法履行职务的行为予以配合"]⟩
theorem rule_58a46af76686_59 (e : Evidence) :
    complete check_58a46af76686_59 e = true ↔ e.sameCase = true ∧ e.context check_58a46af76686_59.subject = .yes ∧
      (∃ a ∈ check_58a46af76686_59.actions, documented check_58a46af76686_59 e a = true) ∧
      ∀ a ∈ check_58a46af76686_59.actions, e.applicable a = .no ∨ documented check_58a46af76686_59 e a = true :=
  complete_iff check_58a46af76686_59 e
set_option maxRecDepth 4096 in
example : tests check_58a46af76686_59 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
