import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十八条（节选）　文职辅警可以协助人民警察从事下列工作：（一）接线查询、窗口服务、证件办理、信息采集与录入等行政管理服务工作；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1c05df9149d2_18 : Rule :=
  ⟨"文职辅警可以协助人民警察从事下列工作", .includeItem, ["接线查询、窗口服务、证件办理、信息采集与录入等行政管理服务工作"]⟩
theorem rule_1c05df9149d2_18 (e : Evidence) :
    review check_1c05df9149d2_18 1 e = positive check_1c05df9149d2_18.mode ↔
    e.scope check_1c05df9149d2_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c05df9149d2_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1c05df9149d2_18 1 e
set_option maxRecDepth 4096 in
example : tests check_1c05df9149d2_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1c05df9149d2_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十八条（节选）　电信设施的安全保护区为：（一）市区内架空电信光（电）缆线路（含附属拉线），向两侧水平延伸0.5米，市区外架空电信光（电）缆线路，向两侧水平延伸一米，并垂直于地面所形成的两平行面内的区域。
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dd381af9db56_28 : Rule :=
  ⟨"电信设施的安全保护区为", .includeItem, ["市区内架空电信光（电）缆线路（含附属拉线），向两侧水平延伸0.5米，市区外架空电信光（电）缆线路，向两侧水平延伸一米，并垂直于地面所形成的两平行面内的区域"]⟩
theorem rule_dd381af9db56_28 (e : Evidence) :
    review check_dd381af9db56_28 1 e = positive check_dd381af9db56_28.mode ↔
    e.scope check_dd381af9db56_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dd381af9db56_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dd381af9db56_28 1 e
set_option maxRecDepth 4096 in
example : tests check_dd381af9db56_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dd381af9db56_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十九条（节选）　禁止实施下列危害或者损坏电信设施的行为：（一）侵占、哄抢、破坏、盗窃电信设施或者擅自拆除电信设施；
原列首项的适用要件与按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dd381af9db56_29 : Rule :=
  ⟨"禁止实施下列危害或者损坏电信设施的行为", .ban, ["侵占、哄抢、破坏、盗窃电信设施或者擅自拆除电信设施"]⟩
theorem rule_dd381af9db56_29 (e : Evidence) :
    review check_dd381af9db56_29 1 e = positive check_dd381af9db56_29.mode ↔
    e.scope check_dd381af9db56_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dd381af9db56_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dd381af9db56_29 1 e
set_option maxRecDepth 4096 in
example : tests check_dd381af9db56_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dd381af9db56_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十一条（节选）　电力电缆线路的保护区：（一）地下电力电缆为电力电缆线路地面标桩两侧各0.75米所形成的两平行线内的区域；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6609f2a8cf6b_21 : Rule :=
  ⟨"电力电缆线路的保护区", .includeItem, ["地下电力电缆为电力电缆线路地面标桩两侧各0.75米所形成的两平行线内的区域"]⟩
theorem rule_6609f2a8cf6b_21 (e : Evidence) :
    review check_6609f2a8cf6b_21 1 e = positive check_6609f2a8cf6b_21.mode ↔
    e.scope check_6609f2a8cf6b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6609f2a8cf6b_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6609f2a8cf6b_21 1 e
set_option maxRecDepth 4096 in
example : tests check_6609f2a8cf6b_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6609f2a8cf6b_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十一条（节选）　防沙治沙应当以风沙灾害治理为重点，改善生态脆弱地区的生态环境：（一）龙江县、甘南县、泰来县、肇源县，重点增加、恢复和保护林草植被，治理土地沙化和草原退化、沙化、碱化；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f772b2d3d01d_31 : Rule :=
  ⟨"防沙治沙应当以风沙灾害治理为重点，改善生态脆弱地区的生态环境", .duty, ["龙江县、甘南县、泰来县、肇源县，重点增加、恢复和保护林草植被，治理土地沙化和草原退化、沙化、碱化"]⟩
theorem rule_f772b2d3d01d_31 (e : Evidence) :
    review check_f772b2d3d01d_31 1 e = positive check_f772b2d3d01d_31.mode ↔
    e.scope check_f772b2d3d01d_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f772b2d3d01d_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f772b2d3d01d_31 1 e
set_option maxRecDepth 4096 in
example : tests check_f772b2d3d01d_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f772b2d3d01d_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
