import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第九条（节选）　全社会应当广泛开展养老、孝老、敬老宣传教育活动，树立尊重、关心、帮助老年人的社会风尚。
同一义务下的连续要求记录
-/
def check_c8036594617d_9 : Rule :=
  ⟨"全社会", ["广泛开展养老、孝老、敬老宣传教育活动", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_c8036594617d_9 (e : Evidence) :
    complete check_c8036594617d_9 e = true ↔ e.sameCase = true ∧ e.context check_c8036594617d_9.subject = .yes ∧
      (∃ a ∈ check_c8036594617d_9.actions, documented check_c8036594617d_9 e a = true) ∧
      ∀ a ∈ check_c8036594617d_9.actions, e.applicable a = .no ∨ documented check_c8036594617d_9 e a = true :=
  complete_iff check_c8036594617d_9 e
set_option maxRecDepth 4096 in
example : tests check_c8036594617d_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
