import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第三十六条（节选）　国家机关工作人员、党代表、人大代表、政协委员、先进模范人物、社会公众人物、教育工作者等应当发挥表率和示范作用，带头参加文明行为促进工作。
同一义务下的连续要求记录
-/
def check_541bb13ef9fa_36 : Rule :=
  ⟨"国家机关工作人员、党代表、人大代表、政协委员、先进模范人物、社会公众人物、教育工作者等", ["发挥表率和示范作用", "带头参加文明行为促进工作"]⟩
theorem rule_541bb13ef9fa_36 (e : Evidence) :
    complete check_541bb13ef9fa_36 e = true ↔ e.sameCase = true ∧ e.context check_541bb13ef9fa_36.subject = .yes ∧
      (∃ a ∈ check_541bb13ef9fa_36.actions, documented check_541bb13ef9fa_36 e a = true) ∧
      ∀ a ∈ check_541bb13ef9fa_36.actions, e.applicable a = .no ∨ documented check_541bb13ef9fa_36 e a = true :=
  complete_iff check_541bb13ef9fa_36 e
set_option maxRecDepth 4096 in
example : tests check_541bb13ef9fa_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
