import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622
原文节选
第三条（节选）　本市行政区域内禁止吸烟的公共场所：（一）公共交通工具及等候、售票厅（室）；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_217877640919_3 : Rule :=
  ⟨"本市行政区域内禁止吸烟的公共场所：", .includeItem, ["公共交通工具及等候、售票厅（室）；"]⟩
theorem rule_217877640919_3 (e : Evidence) :
    review check_217877640919_3 1 e = positive check_217877640919_3.mode ↔
    e.scope check_217877640919_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_217877640919_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_217877640919_3 1 e
set_option maxRecDepth 4096 in
example : tests check_217877640919_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_217877640919_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十二条（节选）　城市道路照明设施维护责任按下列规定划分：（一）市城市道路照明设施行政管理部门直接管理的，由其负责维护；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8486c41c8afe_12 : Rule :=
  ⟨"城市道路照明设施维护责任按下列规定划分：", .standard, ["市城市道路照明设施行政管理部门直接管理的，由其负责维护；"]⟩
theorem rule_8486c41c8afe_12 (e : Evidence) :
    review check_8486c41c8afe_12 1 e = positive check_8486c41c8afe_12.mode ↔
    e.scope check_8486c41c8afe_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8486c41c8afe_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8486c41c8afe_12 1 e
set_option maxRecDepth 4096 in
example : tests check_8486c41c8afe_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8486c41c8afe_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十四条（节选）　禁止下列危害城市道路照明设施的行为：（一）擅自拆除、迁移、改动城市道路照明设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8486c41c8afe_14 : Rule :=
  ⟨"禁止下列危害城市道路照明设施的行为：", .ban, ["擅自拆除、迁移、改动城市道路照明设施；"]⟩
theorem rule_8486c41c8afe_14 (e : Evidence) :
    review check_8486c41c8afe_14 1 e = positive check_8486c41c8afe_14.mode ↔
    e.scope check_8486c41c8afe_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8486c41c8afe_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8486c41c8afe_14 1 e
set_option maxRecDepth 4096 in
example : tests check_8486c41c8afe_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8486c41c8afe_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
