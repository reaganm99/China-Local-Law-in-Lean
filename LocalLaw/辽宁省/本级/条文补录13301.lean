import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第六条（节选）　自贸试验区应当激发市场主体活力，鼓励公民、法人和其他组织开展创新创业，完善以支持改革创新为导向的考核评价体系，建立健全改革创新的容错纠错机制，规范容错实施程序。
同一义务下的连续要求记录
-/
def check_717d784f77f3_6 : Rule :=
  ⟨"自贸试验区", ["激发市场主体活力", "鼓励公民、法人和其他组织开展创新创业", "完善以支持改革创新为导向的考核评价体系", "建立健全改革创新的容错纠错机制", "规范容错实施程序"]⟩
theorem rule_717d784f77f3_6 (e : Evidence) :
    complete check_717d784f77f3_6 e = true ↔ e.sameCase = true ∧ e.context check_717d784f77f3_6.subject = .yes ∧
      (∃ a ∈ check_717d784f77f3_6.actions, documented check_717d784f77f3_6 e a = true) ∧
      ∀ a ∈ check_717d784f77f3_6.actions, e.applicable a = .no ∨ documented check_717d784f77f3_6 e a = true :=
  complete_iff check_717d784f77f3_6 e
set_option maxRecDepth 4096 in
example : tests check_717d784f77f3_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
