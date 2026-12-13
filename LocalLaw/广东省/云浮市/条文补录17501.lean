import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十六条（节选）　在弘扬社会正气方面，支持和鼓励下列文明行为：（一）参加抢险救灾救人、依法制止违法犯罪行为等见义勇为行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d797307f3cdf_16 : Rule :=
  ⟨"在弘扬社会正气方面，支持和鼓励下列文明行为", .support, ["参加抢险救灾救人、依法制止违法犯罪行为等见义勇为行为"]⟩
theorem rule_d797307f3cdf_16 (e : Evidence) :
    review check_d797307f3cdf_16 1 e = positive check_d797307f3cdf_16.mode ↔
    e.scope check_d797307f3cdf_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d797307f3cdf_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d797307f3cdf_16 1 e
set_option maxRecDepth 4096 in
example : tests check_d797307f3cdf_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d797307f3cdf_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
