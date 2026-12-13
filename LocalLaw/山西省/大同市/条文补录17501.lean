import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十七条（节选）　再生资源回收经营者禁止收购下列物品：（一）无合法来源证明的铁路、公路、石油、电力、电信通讯、矿山、水利、测量等专用器材；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b32ac3500a45_17 : Rule :=
  ⟨"再生资源回收经营者禁止收购下列物品", .ban, ["无合法来源证明的铁路、公路、石油、电力、电信通讯、矿山、水利、测量等专用器材"]⟩
theorem rule_b32ac3500a45_17 (e : Evidence) :
    review check_b32ac3500a45_17 1 e = positive check_b32ac3500a45_17.mode ↔
    e.scope check_b32ac3500a45_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b32ac3500a45_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b32ac3500a45_17 1 e
set_option maxRecDepth 4096 in
example : tests check_b32ac3500a45_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b32ac3500a45_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十二条（节选）　农村公路养护作业单位作业时应当采取以下安全措施：（一）设置临时交通安全设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fdc9dd0261d6_32 : Rule :=
  ⟨"农村公路养护作业单位作业时应当采取以下安全措施", .duty, ["设置临时交通安全设施"]⟩
theorem rule_fdc9dd0261d6_32 (e : Evidence) :
    review check_fdc9dd0261d6_32 1 e = positive check_fdc9dd0261d6_32.mode ↔
    e.scope check_fdc9dd0261d6_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fdc9dd0261d6_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fdc9dd0261d6_32 1 e
set_option maxRecDepth 4096 in
example : tests check_fdc9dd0261d6_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fdc9dd0261d6_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二十三条（节选）　养犬人应当依法养犬、规范养犬、文明养犬，妥善饲养和管理犬只，并自觉遵守下列规定：（一）在本户住所或者单位内饲养，不得放任犬只自行外出；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5432534a8641_23 : Rule :=
  ⟨"养犬人应当依法养犬、规范养犬、文明养犬，妥善饲养和管理犬只，并自觉遵守下列规定", .includeItem, ["在本户住所或者单位内饲养，不得放任犬只自行外出"]⟩
theorem rule_5432534a8641_23 (e : Evidence) :
    review check_5432534a8641_23 1 e = positive check_5432534a8641_23.mode ↔
    e.scope check_5432534a8641_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5432534a8641_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5432534a8641_23 1 e
set_option maxRecDepth 4096 in
example : tests check_5432534a8641_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5432534a8641_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二十五条（节选）　有下列情形之一的城市树木，经市城市绿化主管部门批准可以砍伐：（一）严重影响居住安全，且无移植价值的;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5b060620975d_25 : Rule :=
  ⟨"有下列情形之一的城市树木，经市城市绿化主管部门批准可以砍伐", .includeItem, ["严重影响居住安全，且无移植价值的"]⟩
theorem rule_5b060620975d_25 (e : Evidence) :
    review check_5b060620975d_25 1 e = positive check_5b060620975d_25.mode ↔
    e.scope check_5b060620975d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b060620975d_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5b060620975d_25 1 e
set_option maxRecDepth 4096 in
example : tests check_5b060620975d_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5b060620975d_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第二十八条（节选）　有下列情形之一的城市树木，应当按照兼顾公共利益、公共安全和树木正常生长的原则进行修剪：（一）影响架空线使用安全的;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5b060620975d_28 : Rule :=
  ⟨"有下列情形之一的城市树木，应当按照兼顾公共利益、公共安全和树木正常生长的原则进行修剪", .includeItem, ["影响架空线使用安全的"]⟩
theorem rule_5b060620975d_28 (e : Evidence) :
    review check_5b060620975d_28 1 e = positive check_5b060620975d_28.mode ↔
    e.scope check_5b060620975d_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b060620975d_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5b060620975d_28 1 e
set_option maxRecDepth 4096 in
example : tests check_5b060620975d_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5b060620975d_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第二十七条（节选）　在人口集中地区和市、县（区）人民政府依法划定的区域内，禁止从事下列生产经营活动：（一）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害、恶臭或者强烈异味气体物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6937638dab03_27 : Rule :=
  ⟨"在人口集中地区和市、县（区）人民政府依法划定的区域内，禁止从事下列生产经营活动", .ban, ["焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害、恶臭或者强烈异味气体物质"]⟩
theorem rule_6937638dab03_27 (e : Evidence) :
    review check_6937638dab03_27 1 e = positive check_6937638dab03_27.mode ↔
    e.scope check_6937638dab03_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6937638dab03_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6937638dab03_27 1 e
set_option maxRecDepth 4096 in
example : tests check_6937638dab03_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6937638dab03_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第八条（节选）　公民应当维护公共卫生，遵守下列规定：（一）不随地吐痰、便溺；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfb042dda410_8 : Rule :=
  ⟨"公民应当维护公共卫生，遵守下列规定", .duty, ["不随地吐痰、便溺"]⟩
theorem rule_bfb042dda410_8 (e : Evidence) :
    review check_bfb042dda410_8 1 e = positive check_bfb042dda410_8.mode ↔
    e.scope check_bfb042dda410_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfb042dda410_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfb042dda410_8 1 e
set_option maxRecDepth 4096 in
example : tests check_bfb042dda410_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfb042dda410_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十五条（节选）　在河道管理范围内从事下列活动，必须报经水行政主管部门批准；涉及公安、规划和自然资源、应急管理、生态环境、文物等部门的，依据有关法律、法规规定办理：（一）采砂、采石、淘金、取土；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d83fec97de0_15 : Rule :=
  ⟨"在河道管理范围内从事下列活动，必须报经水行政主管部门批准；涉及公安、规划和自然资源、应急管理、生态环境、文物等部门的，依据有关法律、法规规定办理", .includeItem, ["采砂、采石、淘金、取土"]⟩
theorem rule_3d83fec97de0_15 (e : Evidence) :
    review check_3d83fec97de0_15 1 e = positive check_3d83fec97de0_15.mode ↔
    e.scope check_3d83fec97de0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d83fec97de0_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d83fec97de0_15 1 e
set_option maxRecDepth 4096 in
example : tests check_3d83fec97de0_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d83fec97de0_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十二条（节选）　任何单位和个人不得对海绵城市设施实施下列行为：（一）挖掘、穿凿、拆除、改动、损毁、拆卸、移动、占压海绵城市设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f1fbfd5b9a98_22 : Rule :=
  ⟨"任何单位和个人不得对海绵城市设施实施下列行为", .ban, ["挖掘、穿凿、拆除、改动、损毁、拆卸、移动、占压海绵城市设施"]⟩
theorem rule_f1fbfd5b9a98_22 (e : Evidence) :
    review check_f1fbfd5b9a98_22 1 e = positive check_f1fbfd5b9a98_22.mode ↔
    e.scope check_f1fbfd5b9a98_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f1fbfd5b9a98_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f1fbfd5b9a98_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f1fbfd5b9a98_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f1fbfd5b9a98_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第二十一条（节选）　下列人员应当接受消防安全培训：（一）消防安全责任人、消防安全管理人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_117594f21418_21 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .includeItem, ["消防安全责任人、消防安全管理人"]⟩
theorem rule_117594f21418_21 (e : Evidence) :
    review check_117594f21418_21 1 e = positive check_117594f21418_21.mode ↔
    e.scope check_117594f21418_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_117594f21418_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_117594f21418_21 1 e
set_option maxRecDepth 4096 in
example : tests check_117594f21418_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_117594f21418_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
