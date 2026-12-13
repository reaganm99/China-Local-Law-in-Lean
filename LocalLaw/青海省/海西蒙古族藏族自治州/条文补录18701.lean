import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十二条（节选）　活动结束后，应当立即关闭、移除相关设备：（一）临时使用强光源、激光等光源的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_96408371ba92_12 : Rule :=
  ⟨"活动结束后，应当立即关闭、移除相关设备：", .includeItem, ["临时使用强光源、激光等光源的；"]⟩
theorem rule_96408371ba92_12 (e : Evidence) :
    review check_96408371ba92_12 1 e = positive check_96408371ba92_12.mode ↔
    e.scope check_96408371ba92_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96408371ba92_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_96408371ba92_12 1 e
set_option maxRecDepth 4096 in
example : tests check_96408371ba92_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_96408371ba92_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
