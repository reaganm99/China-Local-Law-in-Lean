import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文节选
第十一条（节选）　城市市容和环境卫生责任区的责任：（一）保持市容整洁，无占道经营、店外经营、乱搭建、乱堆放、乱停放、乱张贴、乱涂写、乱刻画、乱开挖、乱吊挂、乱发广告、违规架设管线、违法设置广告等行为；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3e34c64940f9_11 : Rule :=
  ⟨"城市市容和环境卫生责任区的责任：", .includeItem, ["保持市容整洁，无占道经营、店外经营、乱搭建、乱堆放、乱停放、乱张贴、乱涂写、乱刻画、乱开挖、乱吊挂、乱发广告、违规架设管线、违法设置广告等行为；"]⟩
theorem rule_3e34c64940f9_11 (e : Evidence) :
    review check_3e34c64940f9_11 1 e = positive check_3e34c64940f9_11.mode ↔
    e.scope check_3e34c64940f9_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e34c64940f9_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3e34c64940f9_11 1 e
set_option maxRecDepth 4096 in
example : tests check_3e34c64940f9_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3e34c64940f9_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
