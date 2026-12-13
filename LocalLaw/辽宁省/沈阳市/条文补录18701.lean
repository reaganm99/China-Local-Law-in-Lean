import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第十条（节选）　编制战略规划应当遵循下列程序：（一）对城市发展现状和发展趋势进行评估和预测；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0126f2501054_10 : Rule :=
  ⟨"编制战略规划应当遵循下列程序：", .duty, ["对城市发展现状和发展趋势进行评估和预测；"]⟩
theorem rule_0126f2501054_10 (e : Evidence) :
    review check_0126f2501054_10 1 e = positive check_0126f2501054_10.mode ↔
    e.scope check_0126f2501054_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0126f2501054_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0126f2501054_10 1 e
set_option maxRecDepth 4096 in
example : tests check_0126f2501054_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0126f2501054_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十一条（节选）　在共用供热设施保护范围内，任何单位和个人不得从事下列危害共用供热设施安全的活动：（一）建设建筑物、构筑物或者堆放物料；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8bc4ec1029c8_21 : Rule :=
  ⟨"在共用供热设施保护范围内，任何单位和个人不得从事下列危害共用供热设施安全的活动：", .ban, ["建设建筑物、构筑物或者堆放物料；"]⟩
theorem rule_8bc4ec1029c8_21 (e : Evidence) :
    review check_8bc4ec1029c8_21 1 e = positive check_8bc4ec1029c8_21.mode ↔
    e.scope check_8bc4ec1029c8_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bc4ec1029c8_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8bc4ec1029c8_21 1 e
set_option maxRecDepth 4096 in
example : tests check_8bc4ec1029c8_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8bc4ec1029c8_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
