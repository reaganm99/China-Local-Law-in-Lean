import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十四条（节选）　鼓励下列文明行为：（一）见义勇为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b6d9d8eb846f_14 : Rule :=
  ⟨"鼓励下列文明行为", .support, ["见义勇为"]⟩
theorem rule_b6d9d8eb846f_14 (e : Evidence) :
    review check_b6d9d8eb846f_14 1 e = positive check_b6d9d8eb846f_14.mode ↔
    e.scope check_b6d9d8eb846f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6d9d8eb846f_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b6d9d8eb846f_14 1 e
set_option maxRecDepth 4096 in
example : tests check_b6d9d8eb846f_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b6d9d8eb846f_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
