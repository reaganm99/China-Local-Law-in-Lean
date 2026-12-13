import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第五条（节选）　企业职工行使以下民主权利：\（一）依法组织和参加工会；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cbb41a6faf5_5 : Rule :=
  ⟨"企业职工行使以下民主权利：", .includeItem, ["依法组织和参加工会；"]⟩
theorem rule_7cbb41a6faf5_5 (e : Evidence) :
    review check_7cbb41a6faf5_5 1 e = positive check_7cbb41a6faf5_5.mode ↔
    e.scope check_7cbb41a6faf5_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cbb41a6faf5_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cbb41a6faf5_5 1 e
set_option maxRecDepth 4096 in
example : tests check_7cbb41a6faf5_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cbb41a6faf5_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第十一条（节选）　其主要内容是：\（一）工会主席列席涉及职工利益的企业董事会和办公会议，反映职工的意见和要求；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cbb41a6faf5_11 : Rule :=
  ⟨"其主要内容是：", .includeItem, ["工会主席列席涉及职工利益的企业董事会和办公会议，反映职工的意见和要求；"]⟩
theorem rule_7cbb41a6faf5_11 (e : Evidence) :
    review check_7cbb41a6faf5_11 1 e = positive check_7cbb41a6faf5_11.mode ↔
    e.scope check_7cbb41a6faf5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cbb41a6faf5_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cbb41a6faf5_11 1 e
set_option maxRecDepth 4096 in
example : tests check_7cbb41a6faf5_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cbb41a6faf5_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第六条（节选）　有下列见义勇为行为之一的，应当给予保护和奖励：\（一）发现正在预备犯罪，挺身而出予以制止，防止重大案件发生的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2cb6c1df2582_6 : Rule :=
  ⟨"有下列见义勇为行为之一的，应当给予保护和奖励：", .includeItem, ["发现正在预备犯罪，挺身而出予以制止，防止重大案件发生的；"]⟩
theorem rule_2cb6c1df2582_6 (e : Evidence) :
    review check_2cb6c1df2582_6 1 e = positive check_2cb6c1df2582_6.mode ↔
    e.scope check_2cb6c1df2582_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2cb6c1df2582_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2cb6c1df2582_6 1 e
set_option maxRecDepth 4096 in
example : tests check_2cb6c1df2582_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2cb6c1df2582_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十三条（节选）　见义勇为人员及其亲属（指配偶、子女、父母，依靠见义勇为人员生活的十八周岁以下的兄弟姊妹，以及必须依靠见义勇为人员生活的其他亲属），享有就业、入学、住房的优先权：\（一）劳动、人事部门应在同等条件下优先推荐就业，从事个体经营的，工商等部门应优先办理证照，减免相关费用；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2cb6c1df2582_13 : Rule :=
  ⟨"见义勇为人员及其亲属（指配偶、子女、父母，依靠见义勇为人员生活的十八周岁以下的兄弟姊妹，以及必须依靠见义勇为人员生活的其他亲属），享有就业、入学、住房的优先权：", .includeItem, ["劳动、人事部门应在同等条件下优先推荐就业，从事个体经营的，工商等部门应优先办理证照，减免相关费用；"]⟩
theorem rule_2cb6c1df2582_13 (e : Evidence) :
    review check_2cb6c1df2582_13 1 e = positive check_2cb6c1df2582_13.mode ↔
    e.scope check_2cb6c1df2582_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2cb6c1df2582_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2cb6c1df2582_13 1 e
set_option maxRecDepth 4096 in
example : tests check_2cb6c1df2582_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2cb6c1df2582_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第十六条（节选）　对于具有一定保护价值且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以申报历史建筑：（一）反映洛阳历史文化和民俗传统，具有特定时代特征和地域特色的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1729a8f7a203_16 : Rule :=
  ⟨"对于具有一定保护价值且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以申报历史建筑：", .includeItem, ["反映洛阳历史文化和民俗传统，具有特定时代特征和地域特色的；"]⟩
theorem rule_1729a8f7a203_16 (e : Evidence) :
    review check_1729a8f7a203_16 1 e = positive check_1729a8f7a203_16.mode ↔
    e.scope check_1729a8f7a203_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1729a8f7a203_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1729a8f7a203_16 1 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1729a8f7a203_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十九条（节选）　历史文化名镇、名村、街区，传统风貌区的保护责任人应当按照保护规划和下列要求履行保护责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1729a8f7a203_29 : Rule :=
  ⟨"历史文化名镇、名村、街区，传统风貌区的保护责任人应当按照保护规划和下列要求履行保护责任：", .duty, ["保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；"]⟩
theorem rule_1729a8f7a203_29 (e : Evidence) :
    review check_1729a8f7a203_29 1 e = positive check_1729a8f7a203_29.mode ↔
    e.scope check_1729a8f7a203_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1729a8f7a203_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1729a8f7a203_29 1 e
set_option maxRecDepth 4096 in
example : tests check_1729a8f7a203_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1729a8f7a203_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市夏玉米制种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
原文节选
第十五条（节选）　种子生产基地内从事种子生产的农户或经济组织应承担下列义务：\（一）完成合同规定的制种面积；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0fd3b75f2297_15 : Rule :=
  ⟨"种子生产基地内从事种子生产的农户或经济组织应承担下列义务：", .includeItem, ["完成合同规定的制种面积；"]⟩
theorem rule_0fd3b75f2297_15 (e : Evidence) :
    review check_0fd3b75f2297_15 1 e = positive check_0fd3b75f2297_15.mode ↔
    e.scope check_0fd3b75f2297_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0fd3b75f2297_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0fd3b75f2297_15 1 e
set_option maxRecDepth 4096 in
example : tests check_0fd3b75f2297_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0fd3b75f2297_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第三十条（节选）　地质矿产行政主管部门履行监督检查职责时，可以采取下列措施：\（一）对未取得采矿许可证擅自开采矿产资源的，予以查封、扣押采出的矿产品和生产设施，强制填封井（硐）口；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5a6081d19124_30 : Rule :=
  ⟨"地质矿产行政主管部门履行监督检查职责时，可以采取下列措施：", .option, ["对未取得采矿许可证擅自开采矿产资源的，予以查封、扣押采出的矿产品和生产设施，强制填封井（硐）口；"]⟩
theorem rule_5a6081d19124_30 (e : Evidence) :
    review check_5a6081d19124_30 1 e = positive check_5a6081d19124_30.mode ↔
    e.scope check_5a6081d19124_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a6081d19124_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5a6081d19124_30 1 e
set_option maxRecDepth 4096 in
example : tests check_5a6081d19124_30 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5a6081d19124_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三十五条（节选）　在供热设施安全保护范围内，任何单位和个人不得实施下列行为：（一）擅自修建建（构）筑物或者堆放物料；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1a591a385af0_35 : Rule :=
  ⟨"在供热设施安全保护范围内，任何单位和个人不得实施下列行为：", .ban, ["擅自修建建（构）筑物或者堆放物料；"]⟩
theorem rule_1a591a385af0_35 (e : Evidence) :
    review check_1a591a385af0_35 1 e = positive check_1a591a385af0_35.mode ↔
    e.scope check_1a591a385af0_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a591a385af0_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1a591a385af0_35 1 e
set_option maxRecDepth 4096 in
example : tests check_1a591a385af0_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1a591a385af0_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十二条（节选）　供热行政主管部门应当履行下列职责：（一）制定供热管理的相关政策、规范；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1a591a385af0_42 : Rule :=
  ⟨"供热行政主管部门应当履行下列职责：", .role, ["制定供热管理的相关政策、规范；"]⟩
theorem rule_1a591a385af0_42 (e : Evidence) :
    review check_1a591a385af0_42 1 e = positive check_1a591a385af0_42.mode ↔
    e.scope check_1a591a385af0_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a591a385af0_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1a591a385af0_42 1 e
set_option maxRecDepth 4096 in
example : tests check_1a591a385af0_42 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1a591a385af0_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
