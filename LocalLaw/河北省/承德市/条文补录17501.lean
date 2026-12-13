import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十四条（节选）　在供热设施安全保护范围内，任何单位和个人不得实施下列行为:(一)压占供热管线或者附属设施进行建设;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8bd86154a2e1_14 : Rule :=
  ⟨"在供热设施安全保护范围内，任何单位和个人不得实施下列行为", .ban, ["压占供热管线或者附属设施进行建设"]⟩
theorem rule_8bd86154a2e1_14 (e : Evidence) :
    review check_8bd86154a2e1_14 1 e = positive check_8bd86154a2e1_14.mode ↔
    e.scope check_8bd86154a2e1_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bd86154a2e1_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8bd86154a2e1_14 1 e
set_option maxRecDepth 4096 in
example : tests check_8bd86154a2e1_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8bd86154a2e1_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《承德市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3
原文节选
第十五条（节选）　经营快递业务的企业应当遵守以下规定，确保快递服务安全：（一）建立健全安全生产责任制，制定突发事件应急预案，定期开展突发事件应急演练，发生突发事件的，应当按照应急预案及时、妥善处理，并立即向所在地邮政管理机构报告；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ac6330a8d3fd_15 : Rule :=
  ⟨"经营快递业务的企业应当遵守以下规定，确保快递服务安全", .duty, ["建立健全安全生产责任制，制定突发事件应急预案，定期开展突发事件应急演练，发生突发事件的，应当按照应急预案及时、妥善处理，并立即向所在地邮政管理机构报告"]⟩
theorem rule_ac6330a8d3fd_15 (e : Evidence) :
    review check_ac6330a8d3fd_15 1 e = positive check_ac6330a8d3fd_15.mode ↔
    e.scope check_ac6330a8d3fd_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac6330a8d3fd_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ac6330a8d3fd_15 1 e
set_option maxRecDepth 4096 in
example : tests check_ac6330a8d3fd_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ac6330a8d3fd_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十三条（节选）　下列区域内，道路停车泊位不符合施划技术标准或者条件的，不得设置道路停车泊位：（一）影响车辆、行人正常通行，占用消防通道、医疗救护通道、无障碍通道的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7715a93d7ca0_23 : Rule :=
  ⟨"下列区域内，道路停车泊位不符合施划技术标准或者条件的，不得设置道路停车泊位", .includeItem, ["影响车辆、行人正常通行，占用消防通道、医疗救护通道、无障碍通道的"]⟩
theorem rule_7715a93d7ca0_23 (e : Evidence) :
    review check_7715a93d7ca0_23 1 e = positive check_7715a93d7ca0_23.mode ↔
    e.scope check_7715a93d7ca0_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7715a93d7ca0_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7715a93d7ca0_23 1 e
set_option maxRecDepth 4096 in
example : tests check_7715a93d7ca0_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7715a93d7ca0_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
