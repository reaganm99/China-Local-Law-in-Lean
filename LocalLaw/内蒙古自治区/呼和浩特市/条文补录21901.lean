import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十一条（节选）　自觉保护生态环境，遵守下列规定：（一）不得破坏野生动植物栖息、生长环境，不得购买、利用珍稀野生动植物及其制品，不得食用国家明令禁止的野生动植物；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_693b3424b1c4_11 : Rule :=
  ⟨"自觉保护生态环境，遵守下列规定", .includeItem, ["不得破坏野生动植物栖息、生长环境，不得购买、利用珍稀野生动植物及其制品，不得食用国家明令禁止的野生动植物"]⟩
theorem rule_693b3424b1c4_11 (e : Evidence) :
    review check_693b3424b1c4_11 1 e = positive check_693b3424b1c4_11.mode ↔
    e.scope check_693b3424b1c4_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_693b3424b1c4_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_693b3424b1c4_11 1 e
set_option maxRecDepth 4096 in
example : tests check_693b3424b1c4_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_693b3424b1c4_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
