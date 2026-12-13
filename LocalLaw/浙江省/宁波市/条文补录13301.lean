import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三条（节选）　矛盾纠纷多元化解应当坚持和发展新时代“枫桥经验”，遵循预防为主、合法公正、高效便民、多方联动的原则，及时把矛盾纠纷化解在基层、化解在萌芽状态。
同一义务下的连续要求记录
-/
def check_0e4e72e7324c_3 : Rule :=
  ⟨"矛盾纠纷多元化解", ["坚持和发展新时代“枫桥经验”", "遵循预防为主、合法公正、高效便民、多方联动的原则", "及时把矛盾纠纷化解在基层、化解在萌芽状态"]⟩
theorem rule_0e4e72e7324c_3 (e : Evidence) :
    complete check_0e4e72e7324c_3 e = true ↔ e.sameCase = true ∧ e.context check_0e4e72e7324c_3.subject = .yes ∧
      (∃ a ∈ check_0e4e72e7324c_3.actions, documented check_0e4e72e7324c_3 e a = true) ∧
      ∀ a ∈ check_0e4e72e7324c_3.actions, e.applicable a = .no ∨ documented check_0e4e72e7324c_3 e a = true :=
  complete_iff check_0e4e72e7324c_3 e
set_option maxRecDepth 4096 in
example : tests check_0e4e72e7324c_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
