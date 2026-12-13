import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第三十二条（节选）　国家机关、企业事业单位、社会组织、村（居）民委员会等应当根据实际，在内部管理制度、服务规范、村规民约等规范中融入文明行为促进相关规定。
同一义务下的连续要求记录
-/
def check_a05c95beddff_32 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织、村（居）民委员会等", ["根据实际", "在内部管理制度、服务规范、村规民约等规范中融入文明行为促进相关规定"]⟩
theorem rule_a05c95beddff_32 (e : Evidence) :
    complete check_a05c95beddff_32 e = true ↔ e.sameCase = true ∧ e.context check_a05c95beddff_32.subject = .yes ∧
      (∃ a ∈ check_a05c95beddff_32.actions, documented check_a05c95beddff_32 e a = true) ∧
      ∀ a ∈ check_a05c95beddff_32.actions, e.applicable a = .no ∨ documented check_a05c95beddff_32 e a = true :=
  complete_iff check_a05c95beddff_32 e
set_option maxRecDepth 4096 in
example : tests check_a05c95beddff_32 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
