import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第十四条（节选）　单位申请养犬登记：（一）书面申请材料；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_763c0c26e42b_14 : Rule :=
  ⟨"单位申请养犬登记", .includeItem, ["书面申请材料"]⟩
theorem rule_763c0c26e42b_14 (e : Evidence) :
    review check_763c0c26e42b_14 1 e = positive check_763c0c26e42b_14.mode ↔
    e.scope check_763c0c26e42b_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_763c0c26e42b_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_763c0c26e42b_14 1 e
set_option maxRecDepth 4096 in
example : tests check_763c0c26e42b_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_763c0c26e42b_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
