import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第十一条（节选）　鼓励下列文明行为：（一）积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、救灾、助学等慈善公益活动；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96bf4bd3dc1d_11 : Rule :=
  ⟨"鼓励下列文明行为", .support, ["积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、救灾、助学等慈善公益活动"]⟩
theorem rule_96bf4bd3dc1d_11 (e : Evidence) :
    review check_96bf4bd3dc1d_11 1 e = positive check_96bf4bd3dc1d_11.mode ↔
    e.scope check_96bf4bd3dc1d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96bf4bd3dc1d_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96bf4bd3dc1d_11 1 e
set_option maxRecDepth 4096 in
example : tests check_96bf4bd3dc1d_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96bf4bd3dc1d_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
