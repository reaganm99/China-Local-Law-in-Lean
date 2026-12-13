import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十三条（节选）　不得从事下列危及城市排水设施安全的活动：（一）穿凿、堵塞、损毁、盗窃城市排水设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf4c1a855f11_23 : Rule :=
  ⟨"不得从事下列危及城市排水设施安全的活动", .includeItem, ["穿凿、堵塞、损毁、盗窃城市排水设施"]⟩
theorem rule_bf4c1a855f11_23 (e : Evidence) :
    review check_bf4c1a855f11_23 1 e = positive check_bf4c1a855f11_23.mode ↔
    e.scope check_bf4c1a855f11_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf4c1a855f11_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf4c1a855f11_23 1 e
set_option maxRecDepth 4096 in
example : tests check_bf4c1a855f11_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf4c1a855f11_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十四条（节选）　城市综合管廊安全保护区范围内不得从事下列活动：（一）擅自占用、挪移或者损坏城市综合管廊及其附属设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf4c1a855f11_34 : Rule :=
  ⟨"城市综合管廊安全保护区范围内不得从事下列活动", .ban, ["擅自占用、挪移或者损坏城市综合管廊及其附属设施"]⟩
theorem rule_bf4c1a855f11_34 (e : Evidence) :
    review check_bf4c1a855f11_34 1 e = positive check_bf4c1a855f11_34.mode ↔
    e.scope check_bf4c1a855f11_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf4c1a855f11_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf4c1a855f11_34 1 e
set_option maxRecDepth 4096 in
example : tests check_bf4c1a855f11_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf4c1a855f11_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十条（节选）　公民应当维护交通秩序，自觉遵守下列规定：（一）驾驶机动车、非机动车应当按照交通信号指示行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程救险车，不乱停乱放，不占用人行道、盲道、消防通道、应急车道；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8cd96b0ebe2_10 : Rule :=
  ⟨"公民应当维护交通秩序，自觉遵守下列规定", .duty, ["驾驶机动车、非机动车应当按照交通信号指示行驶，服从交通警察指挥，主动让行执行紧急任务的警车、消防车、救护车、工程救险车，不乱停乱放，不占用人行道、盲道、消防通道、应急车道"]⟩
theorem rule_c8cd96b0ebe2_10 (e : Evidence) :
    review check_c8cd96b0ebe2_10 1 e = positive check_c8cd96b0ebe2_10.mode ↔
    e.scope check_c8cd96b0ebe2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8cd96b0ebe2_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8cd96b0ebe2_10 1 e
set_option maxRecDepth 4096 in
example : tests check_c8cd96b0ebe2_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8cd96b0ebe2_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第七十四条（节选）　本条例中，下列专业用语的含义是：（一）共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c722dd296872_74 : Rule :=
  ⟨"本条例中，下列专业用语的含义是", .includeItem, ["共用部位包括建筑物的基础、内外承重墙体、柱、梁、楼板、屋顶、户外的墙面、门厅、楼梯间、走廊、通道、扶手、护栏、电梯井道、架空层以及设备间等"]⟩
theorem rule_c722dd296872_74 (e : Evidence) :
    review check_c722dd296872_74 1 e = positive check_c722dd296872_74.mode ↔
    e.scope check_c722dd296872_74.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c722dd296872_74 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c722dd296872_74 1 e
set_option maxRecDepth 4096 in
example : tests check_c722dd296872_74 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c722dd296872_74 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三条（节选）　本市生活垃圾按照以下标准分类：（一）可回收物，是指适宜回收和资源利用的生活垃圾，包括纸类、塑料、金属、玻璃和织物等；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2ca310dfe2c6_3 : Rule :=
  ⟨"本市生活垃圾按照以下标准分类", .standard, ["可回收物，是指适宜回收和资源利用的生活垃圾，包括纸类、塑料、金属、玻璃和织物等"]⟩
theorem rule_2ca310dfe2c6_3 (e : Evidence) :
    review check_2ca310dfe2c6_3 1 e = positive check_2ca310dfe2c6_3.mode ↔
    e.scope check_2ca310dfe2c6_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ca310dfe2c6_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2ca310dfe2c6_3 1 e
set_option maxRecDepth 4096 in
example : tests check_2ca310dfe2c6_3 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2ca310dfe2c6_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第八条（节选）　银川市紧急救援中心履行院前医疗急救的下列职责：（一）承担院前医疗急救任务，负责全市院前医疗急救的日常组织和指挥调度；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ce036b029e1f_8 : Rule :=
  ⟨"银川市紧急救援中心履行院前医疗急救的下列职责", .includeItem, ["承担院前医疗急救任务，负责全市院前医疗急救的日常组织和指挥调度"]⟩
theorem rule_ce036b029e1f_8 (e : Evidence) :
    review check_ce036b029e1f_8 1 e = positive check_ce036b029e1f_8.mode ↔
    e.scope check_ce036b029e1f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce036b029e1f_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ce036b029e1f_8 1 e
set_option maxRecDepth 4096 in
example : tests check_ce036b029e1f_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ce036b029e1f_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第二十四条（节选）　院前医疗急救服务专项经费应当主要用于下列事项：（一）院前医疗急救体系的建设和运行；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ce036b029e1f_24 : Rule :=
  ⟨"院前医疗急救服务专项经费应当主要用于下列事项", .duty, ["院前医疗急救体系的建设和运行"]⟩
theorem rule_ce036b029e1f_24 (e : Evidence) :
    review check_ce036b029e1f_24 1 e = positive check_ce036b029e1f_24.mode ↔
    e.scope check_ce036b029e1f_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce036b029e1f_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ce036b029e1f_24 1 e
set_option maxRecDepth 4096 in
example : tests check_ce036b029e1f_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ce036b029e1f_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第三十三条（节选）　违反本条例规定，有下列行为之一的，由公安机关依照有关法律、法规的规定予以处罚；构成犯罪的，依法追究刑事责任：（一）没有医疗急救服务需求，反复拨打“120”急救电话或者谎报急救信息，扰乱院前医疗急救秩序的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ce036b029e1f_33 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由公安机关依照有关法律、法规的规定予以处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["没有医疗急救服务需求，反复拨打“120”急救电话或者谎报急救信息，扰乱院前医疗急救秩序的"]⟩
theorem rule_ce036b029e1f_33 (e : Evidence) :
    review check_ce036b029e1f_33 1 e = positive check_ce036b029e1f_33.mode ↔
    e.scope check_ce036b029e1f_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce036b029e1f_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ce036b029e1f_33 1 e
set_option maxRecDepth 4096 in
example : tests check_ce036b029e1f_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ce036b029e1f_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
