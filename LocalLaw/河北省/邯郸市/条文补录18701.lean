import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邯郸市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d
原文节选
第四十四条（节选）　构成犯罪的依法追究刑事责任：（一）对已发现或者群众举报的重大、特大学校安全事故隐患不及时治理或者查处，造成严重后果的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a968ed3179a0_44 : Rule :=
  ⟨"构成犯罪的依法追究刑事责任：", .includeItem, ["对已发现或者群众举报的重大、特大学校安全事故隐患不及时治理或者查处，造成严重后果的；"]⟩
theorem rule_a968ed3179a0_44 (e : Evidence) :
    review check_a968ed3179a0_44 1 e = positive check_a968ed3179a0_44.mode ↔
    e.scope check_a968ed3179a0_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a968ed3179a0_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a968ed3179a0_44 1 e
set_option maxRecDepth 4096 in
example : tests check_a968ed3179a0_44 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a968ed3179a0_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第四十二条（节选）　用水单位有下列情形之一的，报经有管辖权的水行政主管部门批准，水网管理单位限量供水，直至停止供水。（一）未提出用水计划和用水申请的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f6018a5a9fe2_42 : Rule :=
  ⟨"用水单位有下列情形之一的，报经有管辖权的水行政主管部门批准，水网管理单位限量供水，直至停止供水。", .includeItem, ["未提出用水计划和用水申请的；"]⟩
theorem rule_f6018a5a9fe2_42 (e : Evidence) :
    review check_f6018a5a9fe2_42 1 e = positive check_f6018a5a9fe2_42.mode ↔
    e.scope check_f6018a5a9fe2_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6018a5a9fe2_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f6018a5a9fe2_42 1 e
set_option maxRecDepth 4096 in
example : tests check_f6018a5a9fe2_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f6018a5a9fe2_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
