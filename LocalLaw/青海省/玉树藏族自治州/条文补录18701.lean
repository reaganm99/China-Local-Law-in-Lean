import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第二十五条（节选）　除法律法规另有规定外，禁止在饮用水水源一级保护区内从事下列活动：（一）进行水葬或者其他形式的丧葬；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5548bee23828_25 : Rule :=
  ⟨"除法律法规另有规定外，禁止在饮用水水源一级保护区内从事下列活动：", .includeItem, ["进行水葬或者其他形式的丧葬；"]⟩
theorem rule_5548bee23828_25 (e : Evidence) :
    review check_5548bee23828_25 1 e = positive check_5548bee23828_25.mode ↔
    e.scope check_5548bee23828_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5548bee23828_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5548bee23828_25 1 e
set_option maxRecDepth 4096 in
example : tests check_5548bee23828_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5548bee23828_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
