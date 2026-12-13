import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十五条（节选）　禁止在下列区域或者路段设置停车泊位：（一）停车泊位设置后，妨碍消防通道、医疗救护通道、盲道正常使用的；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a606ca755fe_15 : Rule :=
  ⟨"禁止在下列区域或者路段设置停车泊位", .ban, ["停车泊位设置后，妨碍消防通道、医疗救护通道、盲道正常使用的"]⟩
theorem rule_3a606ca755fe_15 (e : Evidence) :
    review check_3a606ca755fe_15 1 e = positive check_3a606ca755fe_15.mode ↔
    e.scope check_3a606ca755fe_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a606ca755fe_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a606ca755fe_15 1 e
set_option maxRecDepth 4096 in
example : tests check_3a606ca755fe_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a606ca755fe_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第九条（节选）　本市倡导和支持下列体现社会主义核心价值观，弘扬社会正气，展现时代新风的文明行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c340d8a07de7_9 : Rule :=
  ⟨"本市倡导和支持下列体现社会主义核心价值观，弘扬社会正气，展现时代新风的文明行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_c340d8a07de7_9 (e : Evidence) :
    review check_c340d8a07de7_9 1 e = positive check_c340d8a07de7_9.mode ↔
    e.scope check_c340d8a07de7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c340d8a07de7_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c340d8a07de7_9 1 e
set_option maxRecDepth 4096 in
example : tests check_c340d8a07de7_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c340d8a07de7_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十条（节选）　任何单位和个人不得从事下列危害发电设施、变电设施、电动汽车充电设施和电力交易设施的行为：（一）闯入风能、太阳能等新能源换流站（接地极址）、变电站内扰乱生产和工作秩序；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c52397c7c526_10 : Rule :=
  ⟨"任何单位和个人不得从事下列危害发电设施、变电设施、电动汽车充电设施和电力交易设施的行为", .ban, ["闯入风能、太阳能等新能源换流站（接地极址）、变电站内扰乱生产和工作秩序"]⟩
theorem rule_c52397c7c526_10 (e : Evidence) :
    review check_c52397c7c526_10 1 e = positive check_c52397c7c526_10.mode ↔
    e.scope check_c52397c7c526_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c52397c7c526_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c52397c7c526_10 1 e
set_option maxRecDepth 4096 in
example : tests check_c52397c7c526_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c52397c7c526_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
