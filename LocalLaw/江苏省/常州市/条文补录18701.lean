import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第四十六条（节选）　禁止下列危害公共汽车客运运营安全、扰乱乘车秩序的行为：（一）非法拦截或者强行上下公共汽车；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f610e5a9c0ba_46 : Rule :=
  ⟨"禁止下列危害公共汽车客运运营安全、扰乱乘车秩序的行为：", .ban, ["非法拦截或者强行上下公共汽车；"]⟩
theorem rule_f610e5a9c0ba_46 (e : Evidence) :
    review check_f610e5a9c0ba_46 1 e = positive check_f610e5a9c0ba_46.mode ↔
    e.scope check_f610e5a9c0ba_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f610e5a9c0ba_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f610e5a9c0ba_46 1 e
set_option maxRecDepth 4096 in
example : tests check_f610e5a9c0ba_46 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f610e5a9c0ba_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
