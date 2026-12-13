import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第七条（节选）　国家公职人员、人大代表、政协委员、先进模范等应当带头遵守物业管理相关规定，充分发挥示范引领作用。
同一义务下的连续要求记录
-/
def check_4b20664d0edc_7 : Rule :=
  ⟨"国家公职人员、人大代表、政协委员、先进模范等", ["带头遵守物业管理相关规定", "充分发挥示范引领作用"]⟩
theorem rule_4b20664d0edc_7 (e : Evidence) :
    complete check_4b20664d0edc_7 e = true ↔ e.sameCase = true ∧ e.context check_4b20664d0edc_7.subject = .yes ∧
      (∃ a ∈ check_4b20664d0edc_7.actions, documented check_4b20664d0edc_7 e a = true) ∧
      ∀ a ∈ check_4b20664d0edc_7.actions, e.applicable a = .no ∨ documented check_4b20664d0edc_7 e a = true :=
  complete_iff check_4b20664d0edc_7 e
set_option maxRecDepth 4096 in
example : tests check_4b20664d0edc_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
