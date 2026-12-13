import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第二十条（节选）　中小学校、幼儿园周边的规划建设活动，应当满足国家和省规定的间距、消防、安全和环保等要求，并遵守下列规定：（一）周边直线延伸二百米范围内，不得设置营业性娱乐场所、酒吧、文身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b5a4d57e07a4_20 : Rule :=
  ⟨"中小学校、幼儿园周边的规划建设活动，应当满足国家和省规定的间距、消防、安全和环保等要求，并遵守下列规定", .includeItem, ["周边直线延伸二百米范围内，不得设置营业性娱乐场所、酒吧、文身服务场所、成人用品商店、互联网上网服务营业场所等不适宜未成年人活动的场所"]⟩
theorem rule_b5a4d57e07a4_20 (e : Evidence) :
    review check_b5a4d57e07a4_20 1 e = positive check_b5a4d57e07a4_20.mode ↔
    e.scope check_b5a4d57e07a4_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5a4d57e07a4_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b5a4d57e07a4_20 1 e
set_option maxRecDepth 4096 in
example : tests check_b5a4d57e07a4_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b5a4d57e07a4_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
