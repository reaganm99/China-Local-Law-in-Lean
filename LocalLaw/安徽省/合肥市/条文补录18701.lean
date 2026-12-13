import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十四条（节选）　用人单位与劳动者在用工前订立劳动合同，尚未用工，有下列情形之一的，用人单位可以提前通知劳动者解除劳动合同，不需支付经济补偿，但应当支付劳动者为订立和准备履行劳动合同而支出的必要费用。（一）依照企业破产法规定进行重整的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6b6e6808be09_24 : Rule :=
  ⟨"用人单位与劳动者在用工前订立劳动合同，尚未用工，有下列情形之一的，用人单位可以提前通知劳动者解除劳动合同，不需支付经济补偿，但应当支付劳动者为订立和准备履行劳动合同而支出的必要费用。", .includeItem, ["依照企业破产法规定进行重整的；"]⟩
theorem rule_6b6e6808be09_24 (e : Evidence) :
    review check_6b6e6808be09_24 1 e = positive check_6b6e6808be09_24.mode ↔
    e.scope check_6b6e6808be09_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b6e6808be09_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6b6e6808be09_24 1 e
set_option maxRecDepth 4096 in
example : tests check_6b6e6808be09_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6b6e6808be09_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
