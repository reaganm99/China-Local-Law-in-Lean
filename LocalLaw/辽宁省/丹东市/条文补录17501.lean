import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十八条（节选）　居家社区养老服务主要包括下列内容：（一）助餐、助浴、助行、助洁、助购、助医等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_76b65bc62918_18 : Rule :=
  ⟨"居家社区养老服务主要包括下列内容", .includeItem, ["助餐、助浴、助行、助洁、助购、助医等生活照料服务"]⟩
theorem rule_76b65bc62918_18 (e : Evidence) :
    review check_76b65bc62918_18 1 e = positive check_76b65bc62918_18.mode ↔
    e.scope check_76b65bc62918_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76b65bc62918_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_76b65bc62918_18 1 e
set_option maxRecDepth 4096 in
example : tests check_76b65bc62918_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_76b65bc62918_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十三条（节选）　下列区域禁止停放机动车：（一）盲道、消防救援通道、医疗救护通道、自行车道和大型公共建筑附近的疏散通道；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_29cafb5215a4_23 : Rule :=
  ⟨"下列区域禁止停放机动车", .includeItem, ["盲道、消防救援通道、医疗救护通道、自行车道和大型公共建筑附近的疏散通道"]⟩
theorem rule_29cafb5215a4_23 (e : Evidence) :
    review check_29cafb5215a4_23 1 e = positive check_29cafb5215a4_23.mode ↔
    e.scope check_29cafb5215a4_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29cafb5215a4_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_29cafb5215a4_23 1 e
set_option maxRecDepth 4096 in
example : tests check_29cafb5215a4_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_29cafb5215a4_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
