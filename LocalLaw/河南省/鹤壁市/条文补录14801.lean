import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第四十条（节选）　市、县（区）人民政府应当制定重污染天气应对预案，向上一级人民政府生态环境主管部门备案，并向社会公布。
同一义务下的连续要求记录
-/
def check_1b642e31db52_40 : Rule :=
  ⟨"市、县（区）人民政府", ["制定重污染天气应对预案", "向上一级人民政府生态环境主管部门备案", "并向社会公布"]⟩
theorem rule_1b642e31db52_40 (e : Evidence) :
    complete check_1b642e31db52_40 e = true ↔ e.sameCase = true ∧ e.context check_1b642e31db52_40.subject = .yes ∧
      (∃ a ∈ check_1b642e31db52_40.actions, documented check_1b642e31db52_40 e a = true) ∧
      ∀ a ∈ check_1b642e31db52_40.actions, e.applicable a = .no ∨ documented check_1b642e31db52_40 e a = true :=
  complete_iff check_1b642e31db52_40 e
set_option maxRecDepth 4096 in
example : tests check_1b642e31db52_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
