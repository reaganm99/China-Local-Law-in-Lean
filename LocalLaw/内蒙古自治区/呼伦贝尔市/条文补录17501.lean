import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十七条（节选）　文明上网，净化网络环境，自觉遵守下列规定：（一）文明发帖、评论，不侮辱、诽谤他人；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f609c299a580_17 : Rule :=
  ⟨"文明上网，净化网络环境，自觉遵守下列规定", .standard, ["文明发帖、评论，不侮辱、诽谤他人"]⟩
theorem rule_f609c299a580_17 (e : Evidence) :
    review check_f609c299a580_17 1 e = positive check_f609c299a580_17.mode ↔
    e.scope check_f609c299a580_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f609c299a580_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f609c299a580_17 1 e
set_option maxRecDepth 4096 in
example : tests check_f609c299a580_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f609c299a580_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
