import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第十五条（节选）　公民应当文明上网，自觉遵守下列行为规范：（一）文明互动，理性表达，不得编造、发布、传播虚假信息以及法律、法规禁止的信息；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a95945bff37_15 : Rule :=
  ⟨"公民应当文明上网，自觉遵守下列行为规范", .includeItem, ["文明互动，理性表达，不得编造、发布、传播虚假信息以及法律、法规禁止的信息"]⟩
theorem rule_3a95945bff37_15 (e : Evidence) :
    review check_3a95945bff37_15 1 e = positive check_3a95945bff37_15.mode ↔
    e.scope check_3a95945bff37_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a95945bff37_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a95945bff37_15 1 e
set_option maxRecDepth 4096 in
example : tests check_3a95945bff37_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a95945bff37_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
