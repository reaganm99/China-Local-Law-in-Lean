import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第四十三条（节选）　公共停车场、向社会开放的专用停车场的使用者应当遵守下列规定：（一）服从停车场工作人员的指挥，按照停车场内交通标志、标线停放车辆，不得违规占用人行道、疏散通道、安全出口、消防车通道、无障碍设施、医疗救护通道等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_709e18a77cb9_43 : Rule :=
  ⟨"公共停车场、向社会开放的专用停车场的使用者应当遵守下列规定", .includeItem, ["服从停车场工作人员的指挥，按照停车场内交通标志、标线停放车辆，不得违规占用人行道、疏散通道、安全出口、消防车通道、无障碍设施、医疗救护通道等"]⟩
theorem rule_709e18a77cb9_43 (e : Evidence) :
    review check_709e18a77cb9_43 1 e = positive check_709e18a77cb9_43.mode ↔
    e.scope check_709e18a77cb9_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_709e18a77cb9_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_709e18a77cb9_43 1 e
set_option maxRecDepth 4096 in
example : tests check_709e18a77cb9_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_709e18a77cb9_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十五条（节选）　生产经营单位的主要负责人应当履行下列安全生产职责：（一）建立健全本单位全员安全生产责任制，并组织落实和考核奖惩；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95956739203e_15 : Rule :=
  ⟨"生产经营单位的主要负责人应当履行下列安全生产职责", .duty, ["建立健全本单位全员安全生产责任制，并组织落实和考核奖惩"]⟩
theorem rule_95956739203e_15 (e : Evidence) :
    review check_95956739203e_15 1 e = positive check_95956739203e_15.mode ↔
    e.scope check_95956739203e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95956739203e_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95956739203e_15 1 e
set_option maxRecDepth 4096 in
example : tests check_95956739203e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95956739203e_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十三条（节选）　商务楼宇、商业综合体等的管理服务单位或者物业服务企业，应当履行下列安全生产职责：（一）协调、配合管理服务区域内的生产经营单位做好安全生产工作，及时告知有关安全注意事项；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95956739203e_33 : Rule :=
  ⟨"商务楼宇、商业综合体等的管理服务单位或者物业服务企业，应当履行下列安全生产职责", .duty, ["协调、配合管理服务区域内的生产经营单位做好安全生产工作，及时告知有关安全注意事项"]⟩
theorem rule_95956739203e_33 (e : Evidence) :
    review check_95956739203e_33 1 e = positive check_95956739203e_33.mode ↔
    e.scope check_95956739203e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95956739203e_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95956739203e_33 1 e
set_option maxRecDepth 4096 in
example : tests check_95956739203e_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95956739203e_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十二条（节选）　经鉴定属于危险房屋的，鉴定单位应当提出以下处理建议：（一）观察使用，适用于当前危险程度较轻采取适当安全技术措施后，尚能短期使用，但需继续观察的房屋；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_967f3f687f43_22 : Rule :=
  ⟨"经鉴定属于危险房屋的，鉴定单位应当提出以下处理建议", .duty, ["观察使用，适用于当前危险程度较轻采取适当安全技术措施后，尚能短期使用，但需继续观察的房屋"]⟩
theorem rule_967f3f687f43_22 (e : Evidence) :
    review check_967f3f687f43_22 1 e = positive check_967f3f687f43_22.mode ↔
    e.scope check_967f3f687f43_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_967f3f687f43_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_967f3f687f43_22 1 e
set_option maxRecDepth 4096 in
example : tests check_967f3f687f43_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_967f3f687f43_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第二十六条（节选）　在堤防和护堤地以及供水工程或者设施安全保护区以外的河道管理范围内从事下列活动，应当按照本条例规定的管理权限，报经河道主管机关批准：（一）采砂、采石、取土、淘金、取水、弃置砂石或者淤泥；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a4849ce809c9_26 : Rule :=
  ⟨"在堤防和护堤地以及供水工程或者设施安全保护区以外的河道管理范围内从事下列活动，应当按照本条例规定的管理权限，报经河道主管机关批准", .includeItem, ["采砂、采石、取土、淘金、取水、弃置砂石或者淤泥"]⟩
theorem rule_a4849ce809c9_26 (e : Evidence) :
    review check_a4849ce809c9_26 1 e = positive check_a4849ce809c9_26.mode ↔
    e.scope check_a4849ce809c9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a4849ce809c9_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a4849ce809c9_26 1 e
set_option maxRecDepth 4096 in
example : tests check_a4849ce809c9_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a4849ce809c9_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十六条（节选）　在燃气设施的安全保护范围内，禁止从事下列活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_802428894222_36 : Rule :=
  ⟨"在燃气设施的安全保护范围内，禁止从事下列活动", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_802428894222_36 (e : Evidence) :
    review check_802428894222_36 1 e = positive check_802428894222_36.mode ↔
    e.scope check_802428894222_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_802428894222_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_802428894222_36 1 e
set_option maxRecDepth 4096 in
example : tests check_802428894222_36 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_802428894222_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十七条（节选）　建设单位或者施工单位从事下列活动，应当与燃气经营者共同制定燃气设施保护方案，采取相应的安全保护措施，并在建设工程开工三日前通知燃气经营者，燃气经营者应当指派技术人员到现场提供安全保护指导：（一）在燃气设施安全保护范围内敷设管道、打桩、顶进、挖掘、钻探；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_802428894222_37 : Rule :=
  ⟨"建设单位或者施工单位从事下列活动，应当与燃气经营者共同制定燃气设施保护方案，采取相应的安全保护措施，并在建设工程开工三日前通知燃气经营者，燃气经营者应当指派技术人员到现场提供安全保护指导", .duty, ["在燃气设施安全保护范围内敷设管道、打桩、顶进、挖掘、钻探"]⟩
theorem rule_802428894222_37 (e : Evidence) :
    review check_802428894222_37 1 e = positive check_802428894222_37.mode ↔
    e.scope check_802428894222_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_802428894222_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_802428894222_37 1 e
set_option maxRecDepth 4096 in
example : tests check_802428894222_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_802428894222_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第五条（节选）　因下列事项产生的涉税信息，该事项的主管部门、单位应当按照规定向税务机关提供：（一）企业、事业组织、个体工商户、社会团体、民办非企业单位以及其他组织的设立、变更、注销登记，组织机构代码证的颁发、变更、注销；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d320533aa587_5 : Rule :=
  ⟨"因下列事项产生的涉税信息，该事项的主管部门、单位应当按照规定向税务机关提供", .includeItem, ["企业、事业组织、个体工商户、社会团体、民办非企业单位以及其他组织的设立、变更、注销登记，组织机构代码证的颁发、变更、注销"]⟩
theorem rule_d320533aa587_5 (e : Evidence) :
    review check_d320533aa587_5 1 e = positive check_d320533aa587_5.mode ↔
    e.scope check_d320533aa587_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d320533aa587_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d320533aa587_5 1 e
set_option maxRecDepth 4096 in
example : tests check_d320533aa587_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d320533aa587_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十条（节选）　下列人员应当参加应对突发事件的初级救护培训和消防安全培训:(一)中小学校(幼儿园)教师、公共交通工具驾乘人员、校车驾乘人员、导游;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4cd48f082797_20 : Rule :=
  ⟨"下列人员应当参加应对突发事件的初级救护培训和消防安全培训", .includeItem, ["中小学校(幼儿园)教师、公共交通工具驾乘人员、校车驾乘人员、导游"]⟩
theorem rule_4cd48f082797_20 (e : Evidence) :
    review check_4cd48f082797_20 1 e = positive check_4cd48f082797_20.mode ↔
    e.scope check_4cd48f082797_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4cd48f082797_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4cd48f082797_20 1 e
set_option maxRecDepth 4096 in
example : tests check_4cd48f082797_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4cd48f082797_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
