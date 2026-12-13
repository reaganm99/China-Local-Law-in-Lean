import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第二十八条（节选）　水行政主管部门应当对生产建设单位下列事项进行监督检查：（一）水土保持方案是否经过批准；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3c9b7394c1ce_28 : Rule :=
  ⟨"水行政主管部门应当对生产建设单位下列事项进行监督检查：", .duty, ["水土保持方案是否经过批准；"]⟩
theorem rule_3c9b7394c1ce_28 (e : Evidence) :
    review check_3c9b7394c1ce_28 1 e = positive check_3c9b7394c1ce_28.mode ↔
    e.scope check_3c9b7394c1ce_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c9b7394c1ce_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3c9b7394c1ce_28 1 e
set_option maxRecDepth 4096 in
example : tests check_3c9b7394c1ce_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3c9b7394c1ce_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第十条（节选）　申请办理采矿许可证的单位和个人,必须符合下列条件,经审查合格的,颁发采矿许可证。（一）具有矿区范围图;
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_beff04350110_10 : Rule :=
  ⟨"申请办理采矿许可证的单位和个人,必须符合下列条件,经审查合格的,颁发采矿许可证。", .duty, ["具有矿区范围图;"]⟩
theorem rule_beff04350110_10 (e : Evidence) :
    review check_beff04350110_10 1 e = positive check_beff04350110_10.mode ↔
    e.scope check_beff04350110_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_beff04350110_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_beff04350110_10 1 e
set_option maxRecDepth 4096 in
example : tests check_beff04350110_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_beff04350110_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第三十三条（节选）　绩效管理工作机构、绩效管理专项考核部门及其工作人员有下列情形之一的，由主管机关或者其他相关机关按照管理权限，依法给予处理：（一）在组织实施绩效管理中，工作效率低下，严重影响绩效管理工作顺利开展的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_183554a0a20c_33 : Rule :=
  ⟨"绩效管理工作机构、绩效管理专项考核部门及其工作人员有下列情形之一的，由主管机关或者其他相关机关按照管理权限，依法给予处理：", .includeItem, ["在组织实施绩效管理中，工作效率低下，严重影响绩效管理工作顺利开展的；"]⟩
theorem rule_183554a0a20c_33 (e : Evidence) :
    review check_183554a0a20c_33 1 e = positive check_183554a0a20c_33.mode ↔
    e.scope check_183554a0a20c_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_183554a0a20c_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_183554a0a20c_33 1 e
set_option maxRecDepth 4096 in
example : tests check_183554a0a20c_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_183554a0a20c_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
