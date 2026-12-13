import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十条（节选）　在下列路段禁止设置路内停车泊位：（一）交通严管街、城市交通核心区主干道的机动车道；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d8a6119fcd8_10 : Rule :=
  ⟨"在下列路段禁止设置路内停车泊位", .includeItem, ["交通严管街、城市交通核心区主干道的机动车道"]⟩
theorem rule_9d8a6119fcd8_10 (e : Evidence) :
    review check_9d8a6119fcd8_10 1 e = positive check_9d8a6119fcd8_10.mode ↔
    e.scope check_9d8a6119fcd8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d8a6119fcd8_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d8a6119fcd8_10 1 e
set_option maxRecDepth 4096 in
example : tests check_9d8a6119fcd8_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d8a6119fcd8_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
