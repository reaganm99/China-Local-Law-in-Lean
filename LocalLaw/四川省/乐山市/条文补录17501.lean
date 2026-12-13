import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十条（节选）　峨眉山保护范围内禁止下列活动：（一）擅自出让或者变相出让世界遗产资源；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ddf28d3f5e0_20 : Rule :=
  ⟨"峨眉山保护范围内禁止下列活动", .ban, ["擅自出让或者变相出让世界遗产资源"]⟩
theorem rule_6ddf28d3f5e0_20 (e : Evidence) :
    review check_6ddf28d3f5e0_20 1 e = positive check_6ddf28d3f5e0_20.mode ↔
    e.scope check_6ddf28d3f5e0_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ddf28d3f5e0_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ddf28d3f5e0_20 1 e
set_option maxRecDepth 4096 in
example : tests check_6ddf28d3f5e0_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ddf28d3f5e0_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
