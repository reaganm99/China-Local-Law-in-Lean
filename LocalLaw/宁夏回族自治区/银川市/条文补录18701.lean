import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十八条（节选）　城市公共供水管道及其附属设施的安全保护范围内，禁止从事下列危害供水设施安全的活动：（一）建造建筑物或者构筑物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_148f56f02fb0_18 : Rule :=
  ⟨"城市公共供水管道及其附属设施的安全保护范围内，禁止从事下列危害供水设施安全的活动：", .ban, ["建造建筑物或者构筑物；"]⟩
theorem rule_148f56f02fb0_18 (e : Evidence) :
    review check_148f56f02fb0_18 1 e = positive check_148f56f02fb0_18.mode ↔
    e.scope check_148f56f02fb0_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_148f56f02fb0_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_148f56f02fb0_18 1 e
set_option maxRecDepth 4096 in
example : tests check_148f56f02fb0_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_148f56f02fb0_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
