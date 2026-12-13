import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十六条（节选）　下列新建、扩建、改建的城市建设项目应当配套建设中水利用设施：\（一）总建筑面积超过二万平方米的宾馆、饭店、商场和高层住宅；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_16 : Rule :=
  ⟨"下列新建、扩建、改建的城市建设项目应当配套建设中水利用设施：", .includeItem, ["总建筑面积超过二万平方米的宾馆、饭店、商场和高层住宅；"]⟩
theorem rule_e7d249ff2f7c_16 (e : Evidence) :
    review check_e7d249ff2f7c_16 1 e = positive check_e7d249ff2f7c_16.mode ↔
    e.scope check_e7d249ff2f7c_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_16 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十七条（节选）　禁止下列危害城市公共供水安全的行为：\（一）将生产或者使用有毒、有害物质单位的生产用水管网系统与城市公共供水管网直接连接；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_37 : Rule :=
  ⟨"禁止下列危害城市公共供水安全的行为：", .ban, ["将生产或者使用有毒、有害物质单位的生产用水管网系统与城市公共供水管网直接连接；"]⟩
theorem rule_e7d249ff2f7c_37 (e : Evidence) :
    review check_e7d249ff2f7c_37 1 e = positive check_e7d249ff2f7c_37.mode ↔
    e.scope check_e7d249ff2f7c_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_37 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十八条（节选）　禁止任何单位和个人的下列用水行为：\（一）擅自在城市公共供水管网系统上直接取水；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_38 : Rule :=
  ⟨"禁止任何单位和个人的下列用水行为：", .ban, ["擅自在城市公共供水管网系统上直接取水；"]⟩
theorem rule_e7d249ff2f7c_38 (e : Evidence) :
    review check_e7d249ff2f7c_38 1 e = positive check_e7d249ff2f7c_38.mode ↔
    e.scope check_e7d249ff2f7c_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_38 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_38 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十条（节选）　排水户不得有下列行为：\（一）未取得排水许可证擅自向排水设施排水；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_50 : Rule :=
  ⟨"排水户不得有下列行为：", .ban, ["未取得排水许可证擅自向排水设施排水；"]⟩
theorem rule_e7d249ff2f7c_50 (e : Evidence) :
    review check_e7d249ff2f7c_50 1 e = positive check_e7d249ff2f7c_50.mode ↔
    e.scope check_e7d249ff2f7c_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_50 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_50 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十五条（节选）　城市供水企业、二次供水管理单位违反本条例规定，有下列行为之一的，由水行政主管部门责令改正，处五千元以上三万元以下的罚款：\（一）未按照规定检修供水设施或者在公共供水设施发生故障后未及时抢修的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_75 : Rule :=
  ⟨"城市供水企业、二次供水管理单位违反本条例规定，有下列行为之一的，由水行政主管部门责令改正，处五千元以上三万元以下的罚款：", .includeItem, ["未按照规定检修供水设施或者在公共供水设施发生故障后未及时抢修的；"]⟩
theorem rule_e7d249ff2f7c_75 (e : Evidence) :
    review check_e7d249ff2f7c_75 1 e = positive check_e7d249ff2f7c_75.mode ↔
    e.scope check_e7d249ff2f7c_75.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_75 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_75 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_75 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_75 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第七十六条（节选）　违反本条例规定，有下列行为之一的，由水行政主管部门责令其改正，予以处罚：\（一）将生产或者使用有毒、有害物质单位的生产用水管网系统与公共供水管网连接的，处一万元以上三万元以下罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_76 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由水行政主管部门责令其改正，予以处罚：", .includeItem, ["将生产或者使用有毒、有害物质单位的生产用水管网系统与公共供水管网连接的，处一万元以上三万元以下罚款；"]⟩
theorem rule_e7d249ff2f7c_76 (e : Evidence) :
    review check_e7d249ff2f7c_76 1 e = positive check_e7d249ff2f7c_76.mode ↔
    e.scope check_e7d249ff2f7c_76.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_76 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_76 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_76 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_76 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十五条（节选）　本条例有关用语的含义：\（一）城市供水，是指城市公共供水和自建设施供水。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d249ff2f7c_85 : Rule :=
  ⟨"本条例有关用语的含义：", .includeItem, ["城市供水，是指城市公共供水和自建设施供水。"]⟩
theorem rule_e7d249ff2f7c_85 (e : Evidence) :
    review check_e7d249ff2f7c_85 1 e = positive check_e7d249ff2f7c_85.mode ↔
    e.scope check_e7d249ff2f7c_85.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d249ff2f7c_85 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d249ff2f7c_85 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d249ff2f7c_85 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d249ff2f7c_85 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
