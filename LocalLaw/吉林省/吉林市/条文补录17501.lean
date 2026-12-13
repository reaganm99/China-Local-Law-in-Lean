import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第六条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会应进行下列准备工作：（一）提出会议议程草案；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5f90def05f0_6 : Rule :=
  ⟨"市人民代表大会会议举行前，市人民代表大会常务委员会应进行下列准备工作", .task, ["提出会议议程草案"]⟩
theorem rule_f5f90def05f0_6 (e : Evidence) :
    review check_f5f90def05f0_6 1 e = positive check_f5f90def05f0_6.mode ↔
    e.scope check_f5f90def05f0_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5f90def05f0_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5f90def05f0_6 1 e
set_option maxRecDepth 4096 in
example : tests check_f5f90def05f0_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5f90def05f0_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十一条（节选）　任何单位和个人在供热设施安全保护范围内，禁止下列行为：（一）修建建（构）筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e87e7ba3a0c_41 : Rule :=
  ⟨"任何单位和个人在供热设施安全保护范围内，禁止下列行为", .ban, ["修建建（构）筑物"]⟩
theorem rule_2e87e7ba3a0c_41 (e : Evidence) :
    review check_2e87e7ba3a0c_41 1 e = positive check_2e87e7ba3a0c_41.mode ↔
    e.scope check_2e87e7ba3a0c_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e87e7ba3a0c_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e87e7ba3a0c_41 1 e
set_option maxRecDepth 4096 in
example : tests check_2e87e7ba3a0c_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e87e7ba3a0c_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十六条（节选）　房屋所有权人或者使用人接到《危险房屋通知书》后，应当按照房屋鉴定机构提出的下列处理建议，排险解危：（一）采取适当安全技术措施后，短期尚能使用但需继续观察的，观察使用；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b4bde82e44b_36 : Rule :=
  ⟨"房屋所有权人或者使用人接到《危险房屋通知书》后，应当按照房屋鉴定机构提出的下列处理建议，排险解危", .includeItem, ["采取适当安全技术措施后，短期尚能使用但需继续观察的，观察使用"]⟩
theorem rule_2b4bde82e44b_36 (e : Evidence) :
    review check_2b4bde82e44b_36 1 e = positive check_2b4bde82e44b_36.mode ↔
    e.scope check_2b4bde82e44b_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b4bde82e44b_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b4bde82e44b_36 1 e
set_option maxRecDepth 4096 in
example : tests check_2b4bde82e44b_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b4bde82e44b_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十六条（节选）　在河道管理范围内进行下列活动的，必须按有关规定报经河道主管部门批准；涉及其他部门的，由河道主管部门会同有关部门批准：(一)采砂、取土、淘金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1730cf77969b_26 : Rule :=
  ⟨"在河道管理范围内进行下列活动的，必须按有关规定报经河道主管部门批准；涉及其他部门的，由河道主管部门会同有关部门批准", .includeItem, ["采砂、取土、淘金"]⟩
theorem rule_1730cf77969b_26 (e : Evidence) :
    review check_1730cf77969b_26 1 e = positive check_1730cf77969b_26.mode ↔
    e.scope check_1730cf77969b_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1730cf77969b_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1730cf77969b_26 1 e
set_option maxRecDepth 4096 in
example : tests check_1730cf77969b_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1730cf77969b_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十七条（节选）　违反本条例的，由河道主管部门或会同有关部门按照下列规定予以处罚：（一）违反第十一条第四款规定，逾期不清淤和不恢复植被的，处10000元至50000元罚款，并由河道主管部门组织清淤，恢复植被，所需费用由建设单位全部承担。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1730cf77969b_37 : Rule :=
  ⟨"违反本条例的，由河道主管部门或会同有关部门按照下列规定予以处罚", .includeItem, ["违反第十一条第四款规定，逾期不清淤和不恢复植被的，处10000元至50000元罚款，并由河道主管部门组织清淤，恢复植被，所需费用由建设单位全部承担"]⟩
theorem rule_1730cf77969b_37 (e : Evidence) :
    review check_1730cf77969b_37 1 e = positive check_1730cf77969b_37.mode ↔
    e.scope check_1730cf77969b_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1730cf77969b_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1730cf77969b_37 1 e
set_option maxRecDepth 4096 in
example : tests check_1730cf77969b_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1730cf77969b_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十一条（节选）　委员会由同级人民政府相关部门、社会团体及有关单位组成，分别承担以下主要职责：（一）发展和改革部门负责将爱国卫生工作纳入全市经济与社会发展中长期规划和年度发展计划，统筹安排爱国卫生事业基本建设项目和资金计划工作。
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_331f7a43daa4_11 : Rule :=
  ⟨"委员会由同级人民政府相关部门、社会团体及有关单位组成，分别承担以下主要职责", .role, ["发展和改革部门负责将爱国卫生工作纳入全市经济与社会发展中长期规划和年度发展计划，统筹安排爱国卫生事业基本建设项目和资金计划工作"]⟩
theorem rule_331f7a43daa4_11 (e : Evidence) :
    review check_331f7a43daa4_11 1 e = positive check_331f7a43daa4_11.mode ↔
    e.scope check_331f7a43daa4_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_331f7a43daa4_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_331f7a43daa4_11 1 e
set_option maxRecDepth 4096 in
example : tests check_331f7a43daa4_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_331f7a43daa4_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
