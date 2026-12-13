import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十四条（节选）　发展规划在报送审核或者批准前，发展规划编制责任单位应当做到：（一）将发展规划草案送有关部门征求意见；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_849a9b82c6da_14 : Rule :=
  ⟨"发展规划在报送审核或者批准前，发展规划编制责任单位应当做到：", .includeItem, ["将发展规划草案送有关部门征求意见；"]⟩
theorem rule_849a9b82c6da_14 (e : Evidence) :
    review check_849a9b82c6da_14 1 e = positive check_849a9b82c6da_14.mode ↔
    e.scope check_849a9b82c6da_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_849a9b82c6da_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_849a9b82c6da_14 1 e
set_option maxRecDepth 4096 in
example : tests check_849a9b82c6da_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_849a9b82c6da_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第二十六条（节选）　公安机关、乡（镇）、街道流动人口服务管理中心（站）和有关行政管理部门及其工作人员有下列行为之一的，对负责的主管人员和其他直接责任人员，视情节轻重，由其上级主管部门或者所在单位给予处分。（一）对侵害流动人口合法权益的行为不依法及时处理的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3ea0235e0099_26 : Rule :=
  ⟨"公安机关、乡（镇）、街道流动人口服务管理中心（站）和有关行政管理部门及其工作人员有下列行为之一的，对负责的主管人员和其他直接责任人员，视情节轻重，由其上级主管部门或者所在单位给予处分。", .includeItem, ["对侵害流动人口合法权益的行为不依法及时处理的；"]⟩
theorem rule_3ea0235e0099_26 (e : Evidence) :
    review check_3ea0235e0099_26 1 e = positive check_3ea0235e0099_26.mode ↔
    e.scope check_3ea0235e0099_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ea0235e0099_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3ea0235e0099_26 1 e
set_option maxRecDepth 4096 in
example : tests check_3ea0235e0099_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3ea0235e0099_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第二条（节选）　本条例所称的特种行业是指：（一）旅馆业；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d2131391aadc_2 : Rule :=
  ⟨"本条例所称的特种行业是指：", .includeItem, ["旅馆业；"]⟩
theorem rule_d2131391aadc_2 (e : Evidence) :
    review check_d2131391aadc_2 1 e = positive check_d2131391aadc_2.mode ↔
    e.scope check_d2131391aadc_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2131391aadc_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d2131391aadc_2 1 e
set_option maxRecDepth 4096 in
example : tests check_d2131391aadc_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d2131391aadc_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
