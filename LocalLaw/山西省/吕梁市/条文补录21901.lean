import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第四十二条（节选）　集中供热设施安全保护范围内，任何单位和个人不得实施下列行为：（一）破坏或者擅自拆除供热管网、井盖、阀门和仪表等供热设施；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3c4bd92e616_42 : Rule :=
  ⟨"集中供热设施安全保护范围内，任何单位和个人不得实施下列行为", .includeItem, ["破坏或者擅自拆除供热管网、井盖、阀门和仪表等供热设施"]⟩
theorem rule_a3c4bd92e616_42 (e : Evidence) :
    review check_a3c4bd92e616_42 1 e = positive check_a3c4bd92e616_42.mode ↔
    e.scope check_a3c4bd92e616_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3c4bd92e616_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3c4bd92e616_42 1 e
set_option maxRecDepth 4096 in
example : tests check_a3c4bd92e616_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3c4bd92e616_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
