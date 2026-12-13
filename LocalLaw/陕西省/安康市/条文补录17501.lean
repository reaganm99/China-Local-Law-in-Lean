import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第九条（节选）　下列情形禁止设置户外广告设施：（一）国家机关、文物保护单位和风景名胜区等的建筑物控制地带内，或者市、县（市、区）人民政府禁止设置户外广告的区域内；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_551502af1f56_9 : Rule :=
  ⟨"下列情形禁止设置户外广告设施", .includeItem, ["国家机关、文物保护单位和风景名胜区等的建筑物控制地带内，或者市、县（市、区）人民政府禁止设置户外广告的区域内"]⟩
theorem rule_551502af1f56_9 (e : Evidence) :
    review check_551502af1f56_9 1 e = positive check_551502af1f56_9.mode ↔
    e.scope check_551502af1f56_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_551502af1f56_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_551502af1f56_9 1 e
set_option maxRecDepth 4096 in
example : tests check_551502af1f56_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_551502af1f56_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十九条（节选）　在河道管理范围内进行下列活动，应当按照河道管理权限报水行政主管部门审批；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_37668a2b39dc_29 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当按照河道管理权限报水行政主管部门审批；涉及其他部门的，由水行政主管部门会同有关部门批准", .duty, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_37668a2b39dc_29 (e : Evidence) :
    review check_37668a2b39dc_29 1 e = positive check_37668a2b39dc_29.mode ↔
    e.scope check_37668a2b39dc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_37668a2b39dc_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_37668a2b39dc_29 1 e
set_option maxRecDepth 4096 in
example : tests check_37668a2b39dc_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_37668a2b39dc_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
