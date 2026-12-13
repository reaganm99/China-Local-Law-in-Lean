import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十一条（节选）　市、县（区）人民政府以及相关主管部门、精神文明建设工作机构应当实施以下鼓励支持措施：（一）依法规范管理“好人有好报”等关爱基金，对生活有困难的先进模范按照规定给予帮扶；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e82a6e792077_21 : Rule :=
  ⟨"市、县（区）人民政府以及相关主管部门、精神文明建设工作机构应当实施以下鼓励支持措施", .includeItem, ["依法规范管理“好人有好报”等关爱基金，对生活有困难的先进模范按照规定给予帮扶"]⟩
theorem rule_e82a6e792077_21 (e : Evidence) :
    review check_e82a6e792077_21 1 e = positive check_e82a6e792077_21.mode ↔
    e.scope check_e82a6e792077_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e82a6e792077_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e82a6e792077_21 1 e
set_option maxRecDepth 4096 in
example : tests check_e82a6e792077_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e82a6e792077_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
