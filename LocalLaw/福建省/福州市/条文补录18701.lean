import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十三条（节选）　消防安全重点单位履行下列消防安全职责：（一）建设和管理微型消防站，已建立单位专职消防队的除外；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_31bbeea1599a_13 : Rule :=
  ⟨"消防安全重点单位履行下列消防安全职责：", .includeItem, ["建设和管理微型消防站，已建立单位专职消防队的除外；"]⟩
theorem rule_31bbeea1599a_13 (e : Evidence) :
    review check_31bbeea1599a_13 1 e = positive check_31bbeea1599a_13.mode ↔
    e.scope check_31bbeea1599a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31bbeea1599a_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_31bbeea1599a_13 1 e
set_option maxRecDepth 4096 in
example : tests check_31bbeea1599a_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_31bbeea1599a_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
