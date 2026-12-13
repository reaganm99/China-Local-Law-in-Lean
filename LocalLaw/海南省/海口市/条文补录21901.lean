import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第十四条（节选）　承办单位应当区别不同情况，将办理代表建议、批评和意见的结果答复代表：（一）应当解决且有条件解决的问题，应尽快解决并明确答复代表；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d452c2f4128a_14 : Rule :=
  ⟨"承办单位应当区别不同情况，将办理代表建议、批评和意见的结果答复代表", .includeItem, ["应当解决且有条件解决的问题，应尽快解决并明确答复代表"]⟩
theorem rule_d452c2f4128a_14 (e : Evidence) :
    review check_d452c2f4128a_14 1 e = positive check_d452c2f4128a_14.mode ↔
    e.scope check_d452c2f4128a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d452c2f4128a_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d452c2f4128a_14 1 e
set_option maxRecDepth 4096 in
example : tests check_d452c2f4128a_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d452c2f4128a_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
