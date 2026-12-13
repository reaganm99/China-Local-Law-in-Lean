import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二十六条（节选）　违反本条例，有下列行为之一的，由城市综合执法部门责令限期改正，并可以按照下列规定予以处罚：（一）无证或者超越资质证书规定的经营范围进行城镇居民二次供水设施设计或者施工的，处以二万元以上五万元以下的罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2d399d8d95c9_26 : Rule :=
  ⟨"违反本条例，有下列行为之一的，由城市综合执法部门责令限期改正，并可以按照下列规定予以处罚：", .includeItem, ["无证或者超越资质证书规定的经营范围进行城镇居民二次供水设施设计或者施工的，处以二万元以上五万元以下的罚款；"]⟩
theorem rule_2d399d8d95c9_26 (e : Evidence) :
    review check_2d399d8d95c9_26 1 e = positive check_2d399d8d95c9_26.mode ↔
    e.scope check_2d399d8d95c9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d399d8d95c9_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2d399d8d95c9_26 1 e
set_option maxRecDepth 4096 in
example : tests check_2d399d8d95c9_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2d399d8d95c9_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
