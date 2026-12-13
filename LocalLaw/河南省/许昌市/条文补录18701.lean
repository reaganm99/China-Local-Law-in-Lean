import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十条（节选）　市容和环境卫生责任人的责任：（一）保持市容整洁，无占道经营、店外经营、乱贴乱画、乱挂乱晒、乱摆乱放、散发广告、违规设置牌匾等行为；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9835f3a0e0aa_10 : Rule :=
  ⟨"市容和环境卫生责任人的责任：", .includeItem, ["保持市容整洁，无占道经营、店外经营、乱贴乱画、乱挂乱晒、乱摆乱放、散发广告、违规设置牌匾等行为；"]⟩
theorem rule_9835f3a0e0aa_10 (e : Evidence) :
    review check_9835f3a0e0aa_10 1 e = positive check_9835f3a0e0aa_10.mode ↔
    e.scope check_9835f3a0e0aa_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9835f3a0e0aa_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9835f3a0e0aa_10 1 e
set_option maxRecDepth 4096 in
example : tests check_9835f3a0e0aa_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9835f3a0e0aa_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
