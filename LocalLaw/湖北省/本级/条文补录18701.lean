import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第六条（节选）　下列重大事项，应当向人大常委会报告，由人大常委会审议，并作出决议、决定：（一）同级党委建议人大常委会讨论、决定的重大事项；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0944aa481ec4_6 : Rule :=
  ⟨"下列重大事项，应当向人大常委会报告，由人大常委会审议，并作出决议、决定：", .includeItem, ["同级党委建议人大常委会讨论、决定的重大事项；"]⟩
theorem rule_0944aa481ec4_6 (e : Evidence) :
    review check_0944aa481ec4_6 1 e = positive check_0944aa481ec4_6.mode ↔
    e.scope check_0944aa481ec4_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0944aa481ec4_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0944aa481ec4_6 1 e
set_option maxRecDepth 4096 in
example : tests check_0944aa481ec4_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0944aa481ec4_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第八条（节选）　下列国家机关、机构和人员可以依法向本级人大常委会提出有关重大事项的议案、报告：（一）人大常委会主任会议；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0944aa481ec4_8 : Rule :=
  ⟨"下列国家机关、机构和人员可以依法向本级人大常委会提出有关重大事项的议案、报告：", .includeItem, ["人大常委会主任会议；"]⟩
theorem rule_0944aa481ec4_8 (e : Evidence) :
    review check_0944aa481ec4_8 1 e = positive check_0944aa481ec4_8.mode ↔
    e.scope check_0944aa481ec4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0944aa481ec4_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0944aa481ec4_8 1 e
set_option maxRecDepth 4096 in
example : tests check_0944aa481ec4_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0944aa481ec4_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十四条（节选）　重大事项的议案、报告，按照下列程序提请审议：（一）人大常委会主任会议提出的，由人大常委会会议审议；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0944aa481ec4_14 : Rule :=
  ⟨"重大事项的议案、报告，按照下列程序提请审议：", .standard, ["人大常委会主任会议提出的，由人大常委会会议审议；"]⟩
theorem rule_0944aa481ec4_14 (e : Evidence) :
    review check_0944aa481ec4_14 1 e = positive check_0944aa481ec4_14.mode ↔
    e.scope check_0944aa481ec4_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0944aa481ec4_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0944aa481ec4_14 1 e
set_option maxRecDepth 4096 in
example : tests check_0944aa481ec4_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0944aa481ec4_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第二十条（节选）　以划拨方式取得土地使用权的，转让房地产时，属于下列情形之一的，经有批准权的人民政府批准，可以不办理土地使用权出让手续，转让方应按本办法第十九条的规定办理手续，并将转让房地产所获收益中的土地收益按国家和省的规定处理。（一）经城市规划行政管理部门批准，转让的土地用于建设《房地产管理法》第二十四条规定的项目的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fda55aeaff0f_20 : Rule :=
  ⟨"以划拨方式取得土地使用权的，转让房地产时，属于下列情形之一的，经有批准权的人民政府批准，可以不办理土地使用权出让手续，转让方应按本办法第十九条的规定办理手续，并将转让房地产所获收益中的土地收益按国家和省的规定处理。", .includeItem, ["经城市规划行政管理部门批准，转让的土地用于建设《房地产管理法》第二十四条规定的项目的；"]⟩
theorem rule_fda55aeaff0f_20 (e : Evidence) :
    review check_fda55aeaff0f_20 1 e = positive check_fda55aeaff0f_20.mode ↔
    e.scope check_fda55aeaff0f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fda55aeaff0f_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fda55aeaff0f_20 1 e
set_option maxRecDepth 4096 in
example : tests check_fda55aeaff0f_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fda55aeaff0f_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十条（节选）　有下列情形之一的，主管机关可以在决定许可时或者决定许可后，变更原申请举行集会、游行、示威的时间、地点、路线，变更应当制作变更决定书，并及时通知集会、游行、示威的负责人。（一）在交通运输高峰路线、高峰时间的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f5ce9bba9c43_10 : Rule :=
  ⟨"有下列情形之一的，主管机关可以在决定许可时或者决定许可后，变更原申请举行集会、游行、示威的时间、地点、路线，变更应当制作变更决定书，并及时通知集会、游行、示威的负责人。", .includeItem, ["在交通运输高峰路线、高峰时间的；"]⟩
theorem rule_f5ce9bba9c43_10 (e : Evidence) :
    review check_f5ce9bba9c43_10 1 e = positive check_f5ce9bba9c43_10.mode ↔
    e.scope check_f5ce9bba9c43_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5ce9bba9c43_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f5ce9bba9c43_10 1 e
set_option maxRecDepth 4096 in
example : tests check_f5ce9bba9c43_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f5ce9bba9c43_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十七条（节选）　任何单位和个人不得在架空电力线路保护区从事下列危害行为：（一）种植可能危及电力设施和供电安全的高杆植物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1bdfdbe77caf_27 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区从事下列危害行为：", .ban, ["种植可能危及电力设施和供电安全的高杆植物；"]⟩
theorem rule_1bdfdbe77caf_27 (e : Evidence) :
    review check_1bdfdbe77caf_27 1 e = positive check_1bdfdbe77caf_27.mode ↔
    e.scope check_1bdfdbe77caf_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1bdfdbe77caf_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1bdfdbe77caf_27 1 e
set_option maxRecDepth 4096 in
example : tests check_1bdfdbe77caf_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1bdfdbe77caf_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
