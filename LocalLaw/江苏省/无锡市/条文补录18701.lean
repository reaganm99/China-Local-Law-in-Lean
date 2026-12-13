import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第七条（节选）　质量监督检查的重点产品是：（一）可能危及人体健康和人身、财产安全的产品；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c211ec5f449d_7 : Rule :=
  ⟨"质量监督检查的重点产品是：", .includeItem, ["可能危及人体健康和人身、财产安全的产品；"]⟩
theorem rule_c211ec5f449d_7 (e : Evidence) :
    review check_c211ec5f449d_7 1 e = positive check_c211ec5f449d_7.mode ↔
    e.scope check_c211ec5f449d_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c211ec5f449d_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c211ec5f449d_7 1 e
set_option maxRecDepth 4096 in
example : tests check_c211ec5f449d_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c211ec5f449d_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
