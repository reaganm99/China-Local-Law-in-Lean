import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十八条（节选）　公民应当自觉遵守下列生态环境卫生文明行为规范：（一）节约能源资源，减少使用一次性物品，优先使用节能环保产品；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_54c40e0d3ebe_18 : Rule :=
  ⟨"公民应当自觉遵守下列生态环境卫生文明行为规范", .duty, ["节约能源资源，减少使用一次性物品，优先使用节能环保产品"]⟩
theorem rule_54c40e0d3ebe_18 (e : Evidence) :
    review check_54c40e0d3ebe_18 1 e = positive check_54c40e0d3ebe_18.mode ↔
    e.scope check_54c40e0d3ebe_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54c40e0d3ebe_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_54c40e0d3ebe_18 1 e
set_option maxRecDepth 4096 in
example : tests check_54c40e0d3ebe_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_54c40e0d3ebe_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
