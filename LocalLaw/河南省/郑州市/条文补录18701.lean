import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十六条（节选）　对于保持既有建设格局基本不变，仅通过局部拆建、保留修缮、完善基础设施以及建筑物功能转换等方式开展的下列城市更新项目，更新区域内不需要编制控制性详细规划，按照经审定的实施方案指导项目实施，办理建设工程规划许可等相关手续：（一）低效厂房、产业园区更新改造，在确保安全的基础上，增加不超过既有建筑面积百分之十五的连廊、改造隔层等设施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_acfc08276f16_26 : Rule :=
  ⟨"对于保持既有建设格局基本不变，仅通过局部拆建、保留修缮、完善基础设施以及建筑物功能转换等方式开展的下列城市更新项目，更新区域内不需要编制控制性详细规划，按照经审定的实施方案指导项目实施，办理建设工程规划许可等相关手续：", .includeItem, ["低效厂房、产业园区更新改造，在确保安全的基础上，增加不超过既有建筑面积百分之十五的连廊、改造隔层等设施；"]⟩
theorem rule_acfc08276f16_26 (e : Evidence) :
    review check_acfc08276f16_26 1 e = positive check_acfc08276f16_26.mode ↔
    e.scope check_acfc08276f16_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_acfc08276f16_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_acfc08276f16_26 1 e
set_option maxRecDepth 4096 in
example : tests check_acfc08276f16_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_acfc08276f16_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十六条（节选）　下列事项由业主依法共同决定：（一）制定和修改业主大会议事规则；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b41c2e8766ba_16 : Rule :=
  ⟨"下列事项由业主依法共同决定：", .includeItem, ["制定和修改业主大会议事规则；"]⟩
theorem rule_b41c2e8766ba_16 (e : Evidence) :
    review check_b41c2e8766ba_16 1 e = positive check_b41c2e8766ba_16.mode ↔
    e.scope check_b41c2e8766ba_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b41c2e8766ba_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b41c2e8766ba_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b41c2e8766ba_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b41c2e8766ba_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第十八条（节选）　业主委员会成员应当符合下列条件：（一）具有完全民事行为能力；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b41c2e8766ba_18 : Rule :=
  ⟨"业主委员会成员应当符合下列条件：", .duty, ["具有完全民事行为能力；"]⟩
theorem rule_b41c2e8766ba_18 (e : Evidence) :
    review check_b41c2e8766ba_18 1 e = positive check_b41c2e8766ba_18.mode ↔
    e.scope check_b41c2e8766ba_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b41c2e8766ba_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b41c2e8766ba_18 1 e
set_option maxRecDepth 4096 in
example : tests check_b41c2e8766ba_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b41c2e8766ba_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十六条（节选）　除业主自行管理外，物业服务区域有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会,作为承担业主委员会职责的临时机构：（一）未达到成立业主大会法定条件的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b41c2e8766ba_26 : Rule :=
  ⟨"除业主自行管理外，物业服务区域有下列情形之一的，街道办事处、乡镇人民政府应当组建物业管理委员会,作为承担业主委员会职责的临时机构：", .includeItem, ["未达到成立业主大会法定条件的；"]⟩
theorem rule_b41c2e8766ba_26 (e : Evidence) :
    review check_b41c2e8766ba_26 1 e = positive check_b41c2e8766ba_26.mode ↔
    e.scope check_b41c2e8766ba_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b41c2e8766ba_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b41c2e8766ba_26 1 e
set_option maxRecDepth 4096 in
example : tests check_b41c2e8766ba_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b41c2e8766ba_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
