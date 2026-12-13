import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第十七条（节选）　下列路段禁止设置道路停车泊位：（一）盲道、消防通道、医疗救护通道、大型公共建筑附近的疏散通道；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f8e95ad0b481_17 : Rule :=
  ⟨"下列路段禁止设置道路停车泊位", .includeItem, ["盲道、消防通道、医疗救护通道、大型公共建筑附近的疏散通道"]⟩
theorem rule_f8e95ad0b481_17 (e : Evidence) :
    review check_f8e95ad0b481_17 1 e = positive check_f8e95ad0b481_17.mode ↔
    e.scope check_f8e95ad0b481_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8e95ad0b481_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f8e95ad0b481_17 1 e
set_option maxRecDepth 4096 in
example : tests check_f8e95ad0b481_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f8e95ad0b481_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
