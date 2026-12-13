import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十五条（节选）　拓展民族团结进步宣传教育网络空间，建设好网上各民族共有精神家园：（一）坚持团结稳定鼓劲、正面宣传为主，发展壮大网上舆论阵地，推进“互联网+民族团结”行动，充分运用网络新媒体开展民族团结进步宣传教育，加快构建全媒体宣传、全业态传播、全平台覆盖的网络宣传工作格局；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_097263a8fa0a_45 : Rule :=
  ⟨"拓展民族团结进步宣传教育网络空间，建设好网上各民族共有精神家园", .includeItem, ["坚持团结稳定鼓劲、正面宣传为主，发展壮大网上舆论阵地，推进“互联网+民族团结”行动，充分运用网络新媒体开展民族团结进步宣传教育，加快构建全媒体宣传、全业态传播、全平台覆盖的网络宣传工作格局"]⟩
theorem rule_097263a8fa0a_45 (e : Evidence) :
    review check_097263a8fa0a_45 1 e = positive check_097263a8fa0a_45.mode ↔
    e.scope check_097263a8fa0a_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_097263a8fa0a_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_097263a8fa0a_45 1 e
set_option maxRecDepth 4096 in
example : tests check_097263a8fa0a_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_097263a8fa0a_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区农业节水灌溉条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
原文节选
第二十九条（节选）　农业节水灌溉资金必须专款专用，主要用于：（一）大中型农业节水灌溉工程建设投资和小型农业节水灌溉工程建设补助；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_39abc3102604_29 : Rule :=
  ⟨"农业节水灌溉资金必须专款专用，主要用于", .duty, ["大中型农业节水灌溉工程建设投资和小型农业节水灌溉工程建设补助"]⟩
theorem rule_39abc3102604_29 (e : Evidence) :
    review check_39abc3102604_29 1 e = positive check_39abc3102604_29.mode ↔
    e.scope check_39abc3102604_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39abc3102604_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_39abc3102604_29 1 e
set_option maxRecDepth 4096 in
example : tests check_39abc3102604_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_39abc3102604_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十六条（节选）　违反本条例第十六条规定，在保护区内有下列行为之一的，由保护区管理机构责令停止违法行为，并按照下列规定进行处罚:（一）破坏鱼类等水生野生动物的洄游通道的，处以恢复原状所需费用的一倍以上三倍以下罚款；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67ce7b90eb86_36 : Rule :=
  ⟨"违反本条例第十六条规定，在保护区内有下列行为之一的，由保护区管理机构责令停止违法行为，并按照下列规定进行处罚", .includeItem, ["破坏鱼类等水生野生动物的洄游通道的，处以恢复原状所需费用的一倍以上三倍以下罚款"]⟩
theorem rule_67ce7b90eb86_36 (e : Evidence) :
    review check_67ce7b90eb86_36 1 e = positive check_67ce7b90eb86_36.mode ↔
    e.scope check_67ce7b90eb86_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67ce7b90eb86_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67ce7b90eb86_36 1 e
set_option maxRecDepth 4096 in
example : tests check_67ce7b90eb86_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67ce7b90eb86_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十条（节选）　举行集会、游行、示威须按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行，并严格遵守下列规定：(一)不得阻拦车辆、堵塞交通、破坏交通工具和设施；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c1c170cfee18_20 : Rule :=
  ⟨"举行集会、游行、示威须按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行，并严格遵守下列规定", .includeItem, ["不得阻拦车辆、堵塞交通、破坏交通工具和设施"]⟩
theorem rule_c1c170cfee18_20 (e : Evidence) :
    review check_c1c170cfee18_20 1 e = positive check_c1c170cfee18_20.mode ↔
    e.scope check_c1c170cfee18_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1c170cfee18_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c1c170cfee18_20 1 e
set_option maxRecDepth 4096 in
example : tests check_c1c170cfee18_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c1c170cfee18_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第三十九条（节选）　自治区人民政府及发展改革、工业和信息化、自然资源、农牧、能源、数据管理等有关部门应当推动能源、化工、稀土、钢铁、铝业、装备制造、农畜产品加工等传统行业全方位、全角度、全链条的数字化改造：（一）推进智慧矿山建设，提升矿山远程管控、数据处理、分析决策水平；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dcd531c30732_39 : Rule :=
  ⟨"自治区人民政府及发展改革、工业和信息化、自然资源、农牧、能源、数据管理等有关部门应当推动能源、化工、稀土、钢铁、铝业、装备制造、农畜产品加工等传统行业全方位、全角度、全链条的数字化改造", .duty, ["推进智慧矿山建设，提升矿山远程管控、数据处理、分析决策水平"]⟩
theorem rule_dcd531c30732_39 (e : Evidence) :
    review check_dcd531c30732_39 1 e = positive check_dcd531c30732_39.mode ↔
    e.scope check_dcd531c30732_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dcd531c30732_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dcd531c30732_39 1 e
set_option maxRecDepth 4096 in
example : tests check_dcd531c30732_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dcd531c30732_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第二十一条（节选）　见义勇为基金用于：（一）表彰、奖励见义勇为人员；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3e34661575be_21 : Rule :=
  ⟨"见义勇为基金用于", .includeItem, ["表彰、奖励见义勇为人员"]⟩
theorem rule_3e34661575be_21 (e : Evidence) :
    review check_3e34661575be_21 1 e = positive check_3e34661575be_21.mode ↔
    e.scope check_3e34661575be_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e34661575be_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3e34661575be_21 1 e
set_option maxRecDepth 4096 in
example : tests check_3e34661575be_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3e34661575be_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
