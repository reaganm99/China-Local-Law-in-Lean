import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十二条（节选）　项目资本金根据开发项目的形象进度分阶段逐步返还：（一）基础完工并验收合格后返还百分之五十；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9fb75a0608cc_12 : Rule :=
  ⟨"项目资本金根据开发项目的形象进度分阶段逐步返还", .includeItem, ["基础完工并验收合格后返还百分之五十"]⟩
theorem rule_9fb75a0608cc_12 (e : Evidence) :
    review check_9fb75a0608cc_12 1 e = positive check_9fb75a0608cc_12.mode ↔
    e.scope check_9fb75a0608cc_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9fb75a0608cc_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9fb75a0608cc_12 1 e
set_option maxRecDepth 4096 in
example : tests check_9fb75a0608cc_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9fb75a0608cc_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第二十条（节选）　电梯使用单位履行下列安全管理职责：（一）制定日常巡查、定期报检、安全培训等安全运行管理制度和岗位安全责任制度，建立一梯一档安全技术档案并长期保存；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa6a11f072a8_20 : Rule :=
  ⟨"电梯使用单位履行下列安全管理职责", .includeItem, ["制定日常巡查、定期报检、安全培训等安全运行管理制度和岗位安全责任制度，建立一梯一档安全技术档案并长期保存"]⟩
theorem rule_fa6a11f072a8_20 (e : Evidence) :
    review check_fa6a11f072a8_20 1 e = positive check_fa6a11f072a8_20.mode ↔
    e.scope check_fa6a11f072a8_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa6a11f072a8_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa6a11f072a8_20 1 e
set_option maxRecDepth 4096 in
example : tests check_fa6a11f072a8_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa6a11f072a8_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
