import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第四十三条（节选）　禁止任何单位和个人实施下列危害供水安全的行为：（一）盗窃、损毁或者擅自启闭供水设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4e2181b9fd90_43 : Rule :=
  ⟨"禁止任何单位和个人实施下列危害供水安全的行为：", .ban, ["盗窃、损毁或者擅自启闭供水设施；"]⟩
theorem rule_4e2181b9fd90_43 (e : Evidence) :
    review check_4e2181b9fd90_43 1 e = positive check_4e2181b9fd90_43.mode ↔
    e.scope check_4e2181b9fd90_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4e2181b9fd90_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4e2181b9fd90_43 1 e
set_option maxRecDepth 4096 in
example : tests check_4e2181b9fd90_43 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4e2181b9fd90_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
